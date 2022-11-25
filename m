From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] z3: use python3
Date: Fri, 25 Nov 2022 21:52:30 +0000
Message-ID: <202797.c1327902910@nixpkgs.nixlore.dev>
In-Reply-To: <202797@nixpkgs.nixlore.dev>
References: <202797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202797#issuecomment-1327902910
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 202797` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- libsForQt512.kdev-php
- libsForQt512.kdev-python
- libsForQt512.kdevelop
- libsForQt512.kdevelop-unwrapped
- libsForQt514.kdev-php
- libsForQt514.kdev-python
- libsForQt514.kdevelop
- libsForQt514.kdevelop-unwrapped

  2 packages failed to build:

- acl2
- freeorion

  38 packages built:

- boogie (dotnetPackages.Boogie)
- cppcheck
- dafny (dotnetPackages.Dafny)
- dotnetPackages.Boogie_2_4_1
- echidna
- fstar
- hal-hardware-analyzer
- haskellPackages.crackNum
- haskellPackages.hevm
- haskellPackages.hz3
- haskellPackages.linearEqSolver
- haskellPackages.ntha
- haskellPackages.sbv
- haskellPackages.z3
- isabelle
- isabelle-components.isabelle-linter
- klee
- libbap
- libsForQt5.kdev-php (libsForQt515.kdev-php ,plasma5Packages.kdev-php)
- libsForQt5.kdev-python (libsForQt515.kdev-python ,plasma5Packages.kdev-python)
- libsForQt5.kdevelop (libsForQt515.kdevelop ,plasma5Packages.kdevelop)
- libsForQt5.kdevelop-unwrapped (libsForQt515.kdevelop-unwrapped ,plasma5Packages.kdevelop-unwrapped)
- petrinizer
- pony-corral
- ponyc
- python310Packages.bap
- python39Packages.bap
- python39Packages.manticore
- rsstail
- solc
- sqlitecpp
- tlaps
- vampire
- z3 (z3_4_8)
- z3-tptp
- z3_4_11
- z3_4_7
- zz

---

acl2 has an unfree license and freeorion fails because boost 1.69.0 fails to build.
