From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: php fails to build on aarch64
Date: Wed, 12 May 2021 12:18:43 +0000
Message-ID: <122711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122711
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
=====================================================================
FAILED TEST SUMMARY
---------------------------------------------------------------------
Bug #66731: file: extensive backtraking, with pcre.jit=0 [tests/cve-2014-3538-nojit.phpt]
Bug #66731: file: extensive backtraking [tests/cve-2014-3538.phpt]
=====================================================================
```
**To Reproduce**
```
nix-build -A php --argstr system aarch64-linux
```
(works if you have `boot.binfmt.emulatedSystems = [ "aarch64-linux" ]` in your `configuration.nix`)

**Notify maintainers**

@NixOS/php

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122711
