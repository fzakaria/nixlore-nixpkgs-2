From: "meithecatte" <meithecatte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Isabelle fails to build image with HOL-Library
Date: Fri, 02 Oct 2020 15:31:00 +0000
Message-ID: <99399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99399
X-GitHub-Login: meithecatte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**To Reproduce**
Steps to reproduce the behavior:
1. `isabelle jedit -l "HOL-Library"`
2. An `Isabelle build` window will appear. Wait for the build to finish.
3. Observe the following error in the build log:
```
Build started for Isabelle/HOL-Library ...
Building HOL-Library ...
HOL-Library: theory HOL-Library.AList
HOL-Library: theory HOL-Library.Adhoc_Overloading
HOL-Library: theory HOL-Library.Monad_Syntax
HOL-Library: theory HOL-Library.State_Monad
HOL-Library: theory HOL-Library.BNF_Axiomatization
HOL-Library: theory HOL-Library.BNF_Corec
HOL-Library: theory HOL-Library.DAList
HOL-Library: theory HOL-Library.Boolean_Algebra
HOL-Library: theory HOL-Library.Cancellation
HOL-Library: theory HOL-Library.Multiset
HOL-Library: theory HOL-Library.Case_Converter
HOL-Library: theory HOL-Library.Code_Lazy
HOL-Library: theory HOL-Library.Simps_Case_Conv
HOL-Library: theory HOL-Library.Extended
HOL-Library: theory HOL-Library.DAList_Multiset
HOL-Library: theory HOL-Library.Multiset_Order
HOL-Library: theory HOL-Library.Permutation
HOL-Library: theory HOL-Library.Char_ord
HOL-Library: theory HOL-Library.Code_Abstract_Nat
HOL-Library: theory HOL-Library.Code_Binary_Nat
HOL-Library: theory HOL-Library.Code_Target_Nat
HOL-Library: theory HOL-Library.Code_Prolog
HOL-Library: theory HOL-Library.Code_Target_Int
HOL-Library: theory HOL-Library.Code_Target_Numeral
HOL-Library: theory HOL-Library.Code_Test
HOL-Library: theory HOL-Library.Comparator
HOL-Library: theory HOL-Library.Conditional_Parametricity
HOL-Library: theory HOL-Library.Confluence
HOL-Library: theory HOL-Library.Confluent_Quotient
HOL-Library: theory HOL-Library.Dlist
HOL-Library: theory HOL-Library.Datatype_Records
HOL-Library: theory HOL-Library.Debug
HOL-Library: theory HOL-Library.Disjoint_Sets
HOL-Library: theory HOL-Library.Dual_Ordered_Lattice
HOL-Library: theory HOL-Library.Permutations
HOL-Library: theory HOL-Library.Fun_Lexorder
HOL-Library: theory HOL-Library.FuncSet
HOL-Library: theory HOL-Library.Equipollence
HOL-Library: theory HOL-Library.Function_Algebras
HOL-Library: theory HOL-Library.Function_Division
HOL-Library: theory HOL-Library.Groups_Big_Fun
HOL-Library: theory HOL-Library.IArray
HOL-Library: theory HOL-Library.Infinite_Set
HOL-Library: theory HOL-Library.Omega_Words_Fun
HOL-Library: theory HOL-Library.Ramsey
HOL-Library: theory HOL-Library.LaTeXsugar
HOL-Library: theory HOL-Library.Lattice_Constructions
HOL-Library: theory HOL-Library.Lattice_Syntax
HOL-Library: theory HOL-Library.Combine_PER
HOL-Library: theory HOL-Library.Complete_Partial_Order2
HOL-Library: theory HOL-Library.ListVector
HOL-Library: theory HOL-Library.List_Lexorder
HOL-Library: theory HOL-Library.Mapping
HOL-Library: theory HOL-Library.More_List
HOL-Library: theory HOL-Library.Poly_Mapping
HOL-Library: theory HOL-Library.AList_Mapping
HOL-Library: theory HOL-Library.Nat_Bijection
HOL-Library: theory HOL-Library.Stream
HOL-Library: theory HOL-Library.Old_Datatype
HOL-Library: theory HOL-Library.Old_Recdef
HOL-Library: theory HOL-Library.Open_State_Syntax
HOL-Library: theory HOL-Library.Option_ord
HOL-Library: theory HOL-Library.Parallel
HOL-Library: theory HOL-Library.Pattern_Aliases
HOL-Library: theory HOL-Library.Perm
HOL-Library: theory HOL-Library.Phantom_Type
HOL-Library: theory HOL-Library.Cardinality
HOL-Library: theory HOL-Library.Power_By_Squaring
HOL-Library: theory HOL-Library.Predicate_Compile_Alternative_Defs
HOL-Library: theory HOL-Library.Predicate_Compile_Quickcheck
HOL-Library: theory HOL-Library.Preorder
HOL-Library: theory HOL-Library.Product_Lexorder
HOL-Library: theory HOL-Library.Numeral_Type
HOL-Library: theory HOL-Library.Product_Plus
HOL-Library: theory HOL-Library.Product_Order
HOL-Library: theory HOL-Library.Finite_Lattice
HOL-Library: theory HOL-Library.Type_Length
HOL-Library: theory HOL-Library.Saturated
HOL-Library: theory HOL-Library.Quantified_Premise_Simproc
HOL-Library: theory HOL-Library.Quotient_Syntax
HOL-Library: theory HOL-Library.Quotient_Option
HOL-Library: theory HOL-Library.Quotient_Product
HOL-Library: theory HOL-Library.Quotient_Set
HOL-Library: theory HOL-Library.Quotient_List
HOL-Library: theory HOL-Library.Quotient_Sum
HOL-Library: theory HOL-Library.Quotient_Type
HOL-Library: theory HOL-Library.RBT_Impl
HOL-Library: theory HOL-Library.Realizers
HOL-Library: theory HOL-Library.Reflection
HOL-Library: theory HOL-Library.Refute
HOL-Library: theory HOL-Library.Rewrite
HOL-Library: theory HOL-Library.Set_Algebras
HOL-Library: theory HOL-Library.Sorting_Algorithms
HOL-Library: theory HOL-Library.Stirling
HOL-Library: theory HOL-Library.Sublist
HOL-Library: theory HOL-Library.Prefix_Order
HOL-Library: theory HOL-Library.Subseq_Order
HOL-Library: theory HOL-Library.Transitive_Closure_Table
HOL-Library: theory HOL-Library.Tree
HOL-Library: theory HOL-Library.Tree_Multiset
HOL-Library: theory HOL-Library.Uprod
HOL-Library: theory HOL-Library.While_Combinator
HOL-Library: theory HOL-Library.Bourbaki_Witt_Fixpoint
HOL-Library: theory HOL-Library.Z2
HOL-Library: theory HOL-Library.Countable
HOL-Library: theory HOL-Library.Countable_Set
HOL-Library: theory HOL-Library.Countable_Complete_Lattices
HOL-Library: theory HOL-Library.Countable_Set_Type
HOL-Library: theory HOL-Library.Set_Idioms
HOL-Library: theory HOL-Library.FSet
HOL-Library: theory HOL-Library.Finite_Map
HOL-Library: theory HOL-Library.RBT
HOL-Library: theory HOL-Library.RBT_Mapping
HOL-Library: theory HOL-Library.RBT_Set
HOL-Library: theory HOL-Library.BigO
HOL-Library: theory HOL-Library.Code_Real_Approx_By_Float
HOL-Library: theory HOL-Library.Diagonal_Subsequence
HOL-Library: theory HOL-Library.Discrete
HOL-Library: theory HOL-Library.Going_To_Filter
HOL-Library: theory HOL-Library.Indicator_Function
HOL-Library: theory HOL-Library.Landau_Symbols
HOL-Library: theory HOL-Library.Lattice_Algebras
HOL-Library: theory HOL-Library.Liminf_Limsup
HOL-Library: theory HOL-Library.Log_Nat
HOL-Library: theory HOL-Library.Lub_Glb
HOL-Library: theory HOL-Library.Multiset_Permutations
HOL-Library: theory HOL-Library.Nonpos_Ints
HOL-Library: theory HOL-Library.OptionalSugar
HOL-Library: theory HOL-Library.Order_Continuity
HOL-Library: theory HOL-Library.Extended_Nat
HOL-Library: theory HOL-Library.Interval
HOL-Library: theory HOL-Library.Float
HOL-Library: theory HOL-Library.Extended_Real
HOL-Library: theory HOL-Library.Interval_Float
HOL-Library: theory HOL-Library.Linear_Temporal_Logic_on_Streams
HOL-Library: theory HOL-Library.Periodic_Fun
HOL-Library: theory HOL-Library.Quadratic_Discriminant
HOL-Library: theory HOL-Library.Extended_Nonnegative_Real
HOL-Library: theory HOL-Library.Sum_of_Squares
HOL-Library: theory HOL-Library.Tree_Real
HOL-Library: theory HOL-Library.Library
HOL-Library FAILED
(see also /home/kuba/.isabelle/Isabelle2020/heaps/polyml-5.8.1_x86_64-linux/log/HOL-Library)
### Rule already declared as introduction (intro)
### \<lbrakk>closed ?S; open ?T\<rbrakk> \<Longrightarrow> closed (?S - ?T)
### Rule already declared as introduction (intro)
### closed ?S \<Longrightarrow> open (- ?S)
### Rule already declared as introduction (intro)
### open ?S \<Longrightarrow> closed (- ?S)
"- \<infinity>"
  :: "ereal"
"\<infinity>"
  :: "ereal"
"True"
  :: "bool"
"True"
  :: "bool"
"ereal (13 / 4)"
  :: "ereal"
### Rule already declared as introduction (intro)
### (\<And>x y. ?A x y \<Longrightarrow> ?B (?f x) (?g y)) \<Longrightarrow>
### rel_fun ?A ?B ?f ?g
### Ignoring duplicate rewrite rule:
### continuous_on ?s1 (\<lambda>x. ?c1) \<equiv> True
### Rule already declared as introduction (intro)
### (\<And>x y. ?A x y \<Longrightarrow> ?B (?f x) (?g y)) \<Longrightarrow>
### rel_fun ?A ?B ?f ?g
### Ignoring duplicate rewrite rule:
### continuous_on ?s1 (\<lambda>x. x) \<equiv> True
### Ignoring duplicate rewrite rule:
### continuous_on ?s1 (\<lambda>x. x) \<equiv> True
\<Sqinter> (Sup ` ?A) =
\<Squnion> (Inf ` {f ` ?A |f. \<forall>Y\<in>?A. f Y \<in> Y})
*** unknown Z3 proof rule "proof-bind"
*** At command "by" (line 297 of "~~/src/HOL/Library/Interval_Float.thy")
*** unknown Z3 proof rule "proof-bind"
*** At command "by" (line 2190 of "~~/src/HOL/Library/Float.thy")
*** unknown Z3 proof rule "proof-bind"
*** At command "by" (line 2119 of "~~/src/HOL/Library/Float.thy")
*** unknown Z3 proof rule "proof-bind"
*** At command "by" (line 1799 of "~~/src/HOL/Library/Poly_Mapping.thy")
*** unknown Z3 proof rule "proof-bind"
*** At command "by" (line 595 of "~~/src/HOL/Library/Ramsey.thy")
Unfinished session(s): HOL-Library
Return code: 2

Session build failed -- prover process remains inactive!
```
**Expected behavior**
The build should finish without an error.

**Additional context**
This does not happen on my Debian machine, with the distributed isabelle tarball. i believe the issue arises due to a mismatch of z3 versions - Isabelle ships with 4.4.0, but nixpkgs replaces it with 4.8.9.

**Notify maintainers**
@jwiegley

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.65, NixOS, 21.03pre244932.84d74ae9c9c (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(kuba): `"nixpkgs-21.03pre244932.84d74ae9c9c"`
 - channels(root): `"nixos-21.03pre244932.84d74ae9c9c"`
 - nixpkgs: `/home/kuba/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: isabelle
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99399
