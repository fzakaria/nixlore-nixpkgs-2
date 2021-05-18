From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Refactor GHC expressions
Date: Tue, 18 May 2021 23:29:17 +0000
Message-ID: <123599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123599
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For lack of a better place my attempt at a to do list (feel free to edit and expand):

* [x] Use new `stdenv.targetPlatform.linker` to check for gold
* [ ] Separate wrapper from compiler derivation 
* [x] Generic expression if possible
* [ ] Support same set of features for all expressions as far as possible
* [ ] Always build a cross compiler

cc @NixOS/haskell

---
GitHub: https://github.com/NixOS/nixpkgs/issues/123599
