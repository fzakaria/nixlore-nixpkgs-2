From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.category-theory: Set highest compatibility to coq 8.14
Date: Wed, 15 Dec 2021 17:57:37 +0000
Message-ID: <150559.c995030220@nixpkgs.nixlore.dev>
In-Reply-To: <150559@nixpkgs.nixlore.dev>
References: <150559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150559#issuecomment-995030220
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Vulcan ~/src/category-theory $ b
* master 449e30e Update README.md with new version info
Vulcan ~/src/category-theory $ coqc --version
The Coq Proof Assistant, version 8.14.1
compiled with OCaml 4.12.0
Vulcan ~/src/category-theory $ make
NOT IN _CoqProject: Solver/Normal.v
NOT IN _CoqProject: Solver/Reify.v
NOT IN _CoqProject: Solver/Decide.v
NOT IN _CoqProject: Solver/Reflect.v
NOT IN _CoqProject: Solver/Tactics.v
NOT IN _CoqProject: Solver/Env.v
NOT IN _CoqProject: Solver/Arrows.v
NOT IN _CoqProject: Solver/Partial.v
NOT IN _CoqProject: Solver/Denote.v
NOT IN _CoqProject: Solver/Categories.v
NOT IN _CoqProject: Solver/Expr.v
NOT IN _CoqProject: Construction/Free.v
NOT IN _CoqProject: Lib/TList.v
NOT IN _CoqProject: Lib/NETList.v
NOT IN _CoqProject: Lib/Tree.v
if [ "" = "" ]; then					\
	make -f Makefile.coq  TIMECMD="time";	\
else								\
	make -f Makefile.coq  -j;			\
fi
make[1]: Entering directory '/Users/johnw/src/category-theory'
make[2]: Nothing to be done for 'real-all'.
make[1]: Leaving directory '/Users/johnw/src/category-theory'
```
