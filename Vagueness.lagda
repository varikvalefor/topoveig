\documentclass{article}

\usepackage{ar}
\usepackage[bw]{agda}
\usepackage{ifsym}
\usepackage{xcolor}
\usepackage{amsmath}
\usepackage{amssymb}
\usepackage{parskip}
\usepackage{mathabx}
\usepackage{unicode-math}
\usepackage{newunicodechar}

\newunicodechar{λ}{\ensuremath{\mathnormal\lambda}}
\newunicodechar{∃}{\ensuremath{\mathnormal\exists}}
\newunicodechar{∄}{\ensuremath{\mathnormal\nexists}}
\newunicodechar{∷}{\ensuremath{\mathnormal\Colon}}
\newunicodechar{∨}{\ensuremath{\mathnormal\vee}}
\newunicodechar{ℕ}{\ensuremath{\mathnormal{\mathbb{N}}}}
\newunicodechar{∈}{\ensuremath{\mathnormal\in}}
\newunicodechar{∉}{\ensuremath{\mathnormal\notin}}
\newunicodechar{∋}{\ensuremath{\mathnormal\ni}}
\newunicodechar{⊆}{\ensuremath{\mathnormal\subseteq}}
\newunicodechar{≡}{\ensuremath{\mathnormal\equiv}}
\newunicodechar{≢}{\ensuremath{\mathnormal\nequiv}}
\newunicodechar{≟}{\ensuremath{\stackrel{?}{=}}}
\newunicodechar{⟨}{\ensuremath{\mathnormal\langle}}
\newunicodechar{⟩}{\ensuremath{\mathnormal\rangle}}
\newunicodechar{⟪}{\ensuremath{\mathnormal{\langle\hspace{-0.2em}\langle}}}
\newunicodechar{⟫}{\ensuremath{\mathnormal{\rangle\hspace{-0.2em}\rangle}}}
\newunicodechar{∎}{\ensuremath{\mathnormal\blacksquare}}
\newunicodechar{∶}{\ensuremath{\mathnormal\colon\!\!}}
\newunicodechar{⊹}{\ensuremath{\mathnormal\dag}}
\newunicodechar{¯}{\ensuremath{\mathnormal{^-}}}
\newunicodechar{◃}{\ensuremath{\mathnormal\triangleleft}}
\newunicodechar{▹}{\ensuremath{\mathnormal\triangleright}}
\newunicodechar{𝕗}{\ensuremath{\mathnormal{\mathbb{f}}}}
\newunicodechar{ℙ}{\ensuremath{\mathnormal{\mathbb{P}}}}
\newunicodechar{𝔽}{\ensuremath{\mathnormal{\mathbb{F}}}}
\newunicodechar{𝕊}{\ensuremath{\mathnormal{\mathbb{S}}}}
\newunicodechar{𝕄}{\ensuremath{\mathnormal{\mathbb{M}}}}
\newunicodechar{𝕃}{\ensuremath{\mathnormal{\mathbb{L}}}}
\newunicodechar{ℚ}{\ensuremath{\mathnormal{\mathbb{Q}}}}
\newunicodechar{ℝ}{\ensuremath{\mathnormal{\mathbb{R}}}}
\newunicodechar{ℤ}{\ensuremath{\mathnormal{\mathbb{Z}}}}
\newunicodechar{𝔻}{\ensuremath{\mathnormal{\mathbb{D}}}}
\newunicodechar{ℂ}{\ensuremath{\mathnormal{\mathbb{C}}}}
\newunicodechar{𝔹}{\ensuremath{\mathnormal{\mathbb{B}}}}
\newunicodechar{ν}{\ensuremath{\mathnormal{\nu}}}
\newunicodechar{μ}{\ensuremath{\mathnormal{\mu}}}
\newunicodechar{◆}{\ensuremath{\mathnormal\blackdiamond}}
\newunicodechar{∙}{\ensuremath{\mathnormal\bullet}}
\newunicodechar{∸}{\ensuremath{\mathnormal\dotdiv}}
\newunicodechar{ᵇ}{\ensuremath{\mathnormal{^\AgdaFontStyle{b}}}}
\newunicodechar{ˢ}{\ensuremath{\mathnormal{^\AgdaFontStyle{s}}}}
\newunicodechar{⁻}{\ensuremath{\mathnormal{^-}}}
\newunicodechar{≥}{\ensuremath{\mathnormal{\geq}}}
\newunicodechar{≯}{\ensuremath{\mathnormal{\ngtr}}}
\newunicodechar{ϕ}{\ensuremath{\mathnormal{\phi}}}
\newunicodechar{χ}{\ensuremath{\mathnormal{\chi}}}
\newunicodechar{∧}{\ensuremath{\mathnormal{\wedge}}}
\newunicodechar{∅}{\ensuremath{\mathnormal{\emptyset}}}
\newunicodechar{∣}{\ensuremath{\mathnormal{|}}}
\newunicodechar{⁇}{\ensuremath{\mathnormal{\mathrm{?\!?}}}}
\newunicodechar{∘}{\ensuremath{\mathnormal{\circ}}}
\newunicodechar{∀}{\ensuremath{\mathnormal{\forall}}}
\newunicodechar{ℓ}{\ensuremath{\mathnormal{\ell}}}
\newunicodechar{σ}{\ensuremath{\mathnormal{\sigma}}}
\newunicodechar{₀}{\ensuremath{\mathnormal{_0}}}
\newunicodechar{₁}{\ensuremath{\mathnormal{_1}}}
\newunicodechar{₂}{\ensuremath{\mathnormal{_2}}}
\newunicodechar{ₘ}{\ensuremath{\mathnormal{_\mathsf{m}}}}
\newunicodechar{ₛ}{\ensuremath{\mathnormal{_\mathsf{s}}}}
\newunicodechar{⊤}{\ensuremath{\mathnormal{\top}}}
\newunicodechar{⊥}{\ensuremath{\mathnormal{\bot}}}
\newunicodechar{≤}{\ensuremath{\mathnormal{\leq}}}
\newunicodechar{⍉}{\ensuremath{\mathnormal{∘\hspace{-0.455em}\backslash}}}
\newunicodechar{⦃}{\ensuremath{\mathnormal{\lbrace\!\lbrace}}}
\newunicodechar{⦄}{\ensuremath{\mathnormal{\rbrace\!\rbrace}}}
\newunicodechar{ᵢ}{\ensuremath{\mathnormal{_i}}}
\newunicodechar{ₗ}{\ensuremath{\mathnormal{_l}}}
\newunicodechar{ₒ}{\ensuremath{\mathnormal{_o}}}
\newunicodechar{ₚ}{\ensuremath{\mathnormal{_p}}}
\newunicodechar{ₙ}{\ensuremath{\mathnormal{_n}}}
\newunicodechar{ᵥ}{\ensuremath{\mathnormal{_v}}}
\newunicodechar{′}{\ensuremath{\mathnormal{'}}}
\newunicodechar{⊎}{\ensuremath{\mathnormal{\uplus}}}
\newunicodechar{≗}{\ensuremath{\mathnormal{\circeq}}}
\newunicodechar{⇒}{\ensuremath{\mathnormal{\Rightarrow}}}
\newunicodechar{⇐}{\ensuremath{\mathnormal{\Leftarrow}}}
\newunicodechar{≈}{\ensuremath{\mathnormal{\approx}}}
\newunicodechar{≉}{\ensuremath{\mathnormal{\napprox}}}
\newunicodechar{⌊}{\ensuremath{\mathnormal{\lfloor}}}
\newunicodechar{⊓}{\ensuremath{\mathnormal{\sqcap}}}
\newunicodechar{⊔}{\ensuremath{\mathnormal{\sqcup}}}
\newunicodechar{⍨}{\raisebox{-0.25ex}{$\ddot\sim$}}

\newcommand\Sym\AgdaSymbol
\newcommand\D\AgdaDatatype
\newcommand\F\AgdaFunction
\newcommand\B\AgdaBound
\newcommand\IC\AgdaInductiveConstructor
\newcommand\Mod\AgdaModule
\newcommand\Op[1]{\AgdaOperator{#1}}
\newcommand\OpF[1]{\Op{\F{#1}}}

\newcommand\sds{\spacefactor\sfcode`.\ \space}

\title{la'o zoi.\ \texttt{Vagueness}\ .zoi.}
\author{la .varik.\ .VALefor.}

\begin{document}
\maketitle

\section{le te kajde}
\paragraph{la .lojban.}
ni'o vy goi la .varik.\ cu kajde fi zo'e joi le su'u su'o da zo'u vo'a na'e skicu da bau la .lojban.\ ja le glibau ki'u zo'e joi lo su'u vo'a na jinvi lo du'u lo nu skicu da bau la .lojban.\ ja le glibau cu jai filri'a lo nu mutce lo ka ce'u jimpe fi da\sds  .i ji'a vy jinvi le du'u le gerna be la'oi .Agda.\ cu zmadu fi le ka ce'u mapti\sds  .i ji'a su'u da zo'u vy jinvi le du'u lo da'i velski be tu'a da cu velski zo'e ja lo se ctaipe be da je cu ronsa lo me'oi .Agda.\ velcki be da\\
.i ku'i vy co'e ja djica curmi lo nu retsku\sds  .i vy na djuno le du'u lo nu retsku na filri'a lo nu facki fi lo velski je jai filri'a

\paragraph{English}
VARIK cautions.  Some thing $t$ exists such that (VARIK does not explain (via English or Lojban) $t$, and the reason for not explaining is relevant to that (VARIK does not opine that explaining (via English or Lojban) $t$ facilitates being extreme in understanding about $t$)).  Additionally, VARIK opines that the syntax of Agda exceeds in being appropriate.  Additionally, some thing $t$ exists such that VARIK opines that a description of $t$ is a description of the type/whatever of $t$ and is redundant with the Agda definition of $t$.\\
But VARIK welcomes questions.  VARIK does not know that questions do not facilitate discovering about descriptions which facilitate.

\section{le vrici / The Miscellaneous}

\begin{code}
{-# OPTIONS --cubical-compatible #-}
{-# OPTIONS --safe #-}

module Vagueness where

open import Level
  using (
    zero;
    _⊔_
  )
open import Function
  using (
    typeOf;
    _on_;
    _∘_;
    _$_;
    id
  )
open import Data.Sum
  using (
    _⊎_
  )
open import Data.Product
  using (
    uncurry;
    proj₁;
    _×_;
    _,_;
    Σ;
    ∃
  )
open import Data.Rational
  as ℚ
  using (
    ℚ
  )
open import Relation.Binary
  using (
    IsEquivalence
  )
open import Relation.Nullary
  using (
    ¬_
  )
open import Relation.Binary.PropositionalEquality
  as ≡
  using (
    _≡_
  )
\end{code}

\section{le me'oi .interval.\ se ctaipe / The Interval Type}

\begin{code}
record Interval a : Set (Level.suc a) where
  field
    I : Set a
    i0 : I
    i1 : I
    _≈_ : I → I → Set a
    Eqv : IsEquivalence _≈_
    nd : ¬_ $ i0 ≈ i1
\end{code}

\section{le mutce be le ka ce'u sucta / The Thing which is Very Abstract}

\begin{code}
module VA {a b c d}
          (A : Set a)
          (B : A → Set b)
          (Iv : Interval c)
          (_≈_ : (x : A) → B x → B x → Set d)
  where
  open Interval Iv
    using (
      i0;
      i1;
      I
    )
\end{code}

\subsection{lo se ctaipe co su'u pavdzakai / The Uniqueness Types}

\begin{code}
  Inj : {t : A} → (I → B t) → Set (d ⊔ c)
  Inj i = (j k : I) → _≈_ _ (i j) (i k) → Interval._≈_ Iv j k
\end{code}

\subsection{lo se ctaipe co su'u jorne pe'a / The Types regarding ``Connectedness''}

\begin{code}
  record J {t : A} (x z : B t) : Set (b ⊔ c ⊔ d)
    where
    field
     f : I → B t
     inj : Inj f
     d₀ : _≈_ t x $ f i0
     d₁ : _≈_ t z $ f i1
\end{code}

\subsection{lo se ctaipe co su'u ranji pe'a smuvrici / The Types regarding Vagueness}
\paragraph{la .lojban.}
ni'o la .varik.\ cu jinvi le du'u ro da zo'u ga jo ctaipe lo me'oi .\F{Vg}.\ be da gi lo ro ctaipe be lo me'oi .\B{B}.\ be da cu jorne pe'a lo ro ctaipe be lo me'oi .\B{B}.\ be da

\paragraph{English}
VARIK opines that for all \B t, iff a term of \F{Vg} \B t exists, then all terms of \B B \B t are ``connected'' to all terms of \B B \B t.

\begin{code}
  Vg : A → Set (b ⊔ c ⊔ d)
  Vg t = (x z : B t) → J x z
\end{code}

\subsection{lo se ctaipe co su'u na'e ranji pe'a smuvrici / The Types regarding Ambiguity}
\paragraph{la .lojban.}
ni'o la .varik.\ cu jinvi le du'u ro da zo'u ga jo ctaipe lo me'oi .\F{Am}.\ be da gi jitfa fa le du'u lo ro ctaipe be lo me'oi .\B{B}.\ be da cu jorne pe'a lo ro ctaipe be lo me'oi .\B{B}.\ be da

\paragraph{English}
VARIK opines that for all \B t, iff a term of \F{Am} \B t exists, then a thing which is \emph{false} is that all terms of \B B \B t are ``connected'' to all terms of \B B \B t.

\begin{code}
  Am : A → Set (b ⊔ c ⊔ d)
  Am t = ∃ $ ¬_ ∘ uncurry (J {t})
\end{code}

\section{le zmadu be fi le ka la .varik.\ cu jinvi lo du'u frili fa lo nu ciksi fo lo srana be ce'u / The Thing which (as-opined-by VARIK) Exceeds in Being Easy and in Being Usable}

\begin{code}
module VA2 {a b c d}
           (A : Set a)
           (B : Set b)
           (f : A → B)
           (Iv : Interval c)
           (_≈_ : B → B → Set d)
  where
  open Interval Iv
    using (
      i0;
      i1;
      I
    )
\end{code}

\subsection{lo se ctaipe co su'u pavdzakai / The Uniqueness Types}

\begin{code}
  Inj : (I → B) → Set (c ⊔ d)
  Inj i = (j k : I) → i j ≈ i k → Interval._≈_ Iv j k
\end{code}

\subsection{lo se ctaipe co su'u jorne pe'a / The Types regarding ``Connectedness''}
\paragraph{la .lojban.}
ni'o sa'u la .varik.\ cu jinvi le du'u ga jo ctaipe la'o zoi.\ \F J \B x \B z\ .zoi.\ gi la'e zo'oi .\B x.\ na'e ke tolmapti sampu ke'e ke me'oi .\B f.\ jorne pe'a la'e zo'oi .\B z.

\paragraph{English}
SIMPLIFICATION.\@  VARIK opines that (a term of \F J \B x \B z\ exists iff \B x is non-trivially \B f-connected to \B z).

\begin{code}
  record J (x z : A) : Set (b ⊔ c ⊔ d) where
    field
      g : I → B
      inj : Inj g
      d₀ : f x ≈ g i0
      d₁ : f z ≈ g i1
\end{code}

\subsection{lo se ctaipe co su'u ranji pe'a smuvrici / The Types regarding Vagueness}

\begin{code}
  Vg : Set (a ⊔ b ⊔ c ⊔ d)
  Vg = (x z : A) → J x z
\end{code}

\subsection{lo se ctaipe co su'u na'e ranji pe'a smuvrici / The Types regarding Ambiguity}

\begin{code}
  record Am : typeOf Vg where
    field
      x : A
      z : A
      nd : ¬_ $ f x ≈ f z
      ct : (g : I → B) → Inj g → ¬_ (f x ≈ g i0) ⊎ ¬_ (f z ≈ g i1)
\end{code}

\subsection{le ctaipe be le su'u na'e ranji pe'a smuvrici naja cu na'e ke ranji pe'a smuvrici / The Proof of that (Ambiguity Implies Non-Vagueness)}

\begin{code}
  Am→¬Vg : Am → ¬ Vg
  Am→¬Vg am v with Am.ct am (J.g v') $ J.inj v'
    where
    v' = v (Am.x am) $ Am.z am
  ... | _⊎_.inj₁ n0 = n0 $ J.d₀ $ v (Am.x am) $ Am.z am
  ... | _⊎_.inj₂ n1 = n1 $ J.d₁ $ v (Am.x am) $ Am.z am
\end{code}

\subsection{le se ctaipe co su'u pavysmu / The Specific/Precise Type}

\begin{code}
  Sp : Set (a ⊔ d)
  Sp = (x z : A) → f x ≈ f z
\end{code}

\subsection{le se ctaipe co su'u prane pe'a lo ka ce'u ranji pe'a smuvrici / The Types regarding ``Pure'' Vagueness}

\begin{code}
  Vg! : Set (a ⊔ b ⊔ c ⊔ d)
  Vg! = Vg × ¬ Sp
\end{code}

\subsection{le se ctaipe co su'u prane pe'a lo ka ce'u na'e ranji pe'a smuvrici / The Types regarding ``Pure'' Ambiguity}

\begin{code}
  Am! : typeOf Vg!
  Am! = Am × ¬ Sp
\end{code}

\subsection{le ctaipe be le su'u ranji pe'a smuvrici janai cu prane le ka ce'u ranji pe'a smuvrici / The Proof of that (``Perfect'' Vagueness Implies Vagueness)}

\begin{code}
  Vg!→Vg : Vg! → Vg
  Vg!→Vg = Σ.proj₁
\end{code}

\subsection{le ctaipe be le su'u na'e ranji pe'a smuvrici naja cu na'e pavysmu / The Proof of that (Ambiguity Implies Non-Specificity)}

\begin{code}
  Am→¬Sp : Am → ¬ Sp
  Am→¬Sp am sp = Am.nd am $ sp (Am.x am) $ Am.z am
\end{code}

\subsection{le ctaipe be le su'u na'e ke na'e ranji pe'a smuvrici ke'e janai cu na'e pavysmu / The Proof of that (Non-Specificity Implies Ambiguity)}

\begin{code}
  ¬Sp→Am : Am → ¬ Sp
  ¬Sp→Am sp am = {!!}
\end{code}

\subsection{le ctaipe be le su'u na'e ranji pe'a smuvrici janai cu prane le ka ce'u na'e ranji pe'a smuvrici / The Proof of that (``Perfect'' Ambiguity Implies Ambiguity)}

\begin{code}
  Am!→Am : Am! → Am
  Am!→Am = Σ.proj₁
\end{code}

\subsection{la'o zoi.\ \F{VA→VA2}\ .zoi.}

\begin{code}
VA→VA2 : ∀ {a b c} → {A : Set a} → {B : A → Set b}
       → (x : A)
       → (Iv : Interval c)
       → (_≈_ : (x : A) → (_ _ : B x) → Set b)
       → VA.Vg A B Iv _≈_ x
       → VA2.Vg (B x) (B x) id Iv (_≈_ _)
VA→VA2 _ _ _ vg b1 b2 = record {
  g = VA.J.f v;
  inj = VA.J.inj v;
  d₀ = VA.J.d₀ v;
  d₁ = VA.J.d₁ v
  }
  where
  v = vg b1 b2
\end{code}

\section{le mupli / Examples}

\begin{code}
module Mupli where
  module Bangu where
    Term : Set
    Term = {!!}

    Meaning : Set
    Meaning = {!!}

    IsMeaning : Term → Meaning → Set
    IsMeaning = {!!}

    MeaningOf : Term → Set
    MeaningOf = Σ Meaning ∘ IsMeaning

    Dun : (x : Term) → (_ _ : MeaningOf x) → Set
    Dun = {!!}

    Ix : Interval zero
    Ix = {!!}

    Vague : Term → Set
    Vague = VA.Vg Term MeaningOf Ix Dun

    Ambiguous : Term → Set
    Ambiguous = VA.Am Term MeaningOf Ix Dun

  module Lijda where
    Lijda : Set
    Lijda = {!!}

    IsSatanism : Lijda → Set
    IsSatanism = {!!}

    _≈_ : Lijda → Lijda → Set
    _≈_ = {!!}

    Iv : Interval zero
    Iv = record {
      I = ℚ;
      i0 = ℚ.0ℚ;
      i1 = ℚ.1ℚ;
      _≈_ = _≡_;
      Eqv = ≡.isEquivalence;
      nd = λ ()
      }

    -- ni'o la .varik. cu morji le du'u vo'a
    -- retsku le na'e tarmi preti se pi'o le tavla
    -- kumfa pe'a
    -- .i na birti fa la .varik.
    preti : let S = Σ Lijda IsSatanism in
            let Px = λ f → f S _ id Iv $ _≈_ on proj₁ in
            Px VA2.Vg ⊎ Px VA2.Am
    preti = {!!}

  module Chomsky where
    BanguKlesi : Set
    BanguKlesi = {!!}

    Idiolect : BanguKlesi → Set
    Idiolect = {!!}

    Iv : Interval zero
    Iv = {!!}

    _≈_ : (t : _) → (_ _ : Idiolect t) → Set
    _≈_ = {!!}

    _ : let Px = λ f → (t : _) → f BanguKlesi Idiolect Iv _≈_ t in
        Px VA.Vg ⊎ Px VA.Am
    _ = {!!}
\end{code}
\end{document}
