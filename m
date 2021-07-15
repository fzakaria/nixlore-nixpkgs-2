From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: idris2 REPL is broken
Date: Thu, 15 Jul 2021 21:44:13 +0000
Message-ID: <130310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130310
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
$ idris2
     ____    __     _         ___                                           
    /  _/___/ /____(_)____   |__ \                                          
    / // __  / ___/ / ___/   __/ /     Version 0.4.0
  _/ // /_/ / /  / (__  )   / __/      https://www.idris-lang.org           
 /___/\__,_/_/  /_/____/   /____/      Type :? for help                     

Welcome to Idris 2.  Enjoy yourself!
Uncaught error: Error: Module Prelude not found

(Interactive):1:1--1:1
 1 | 
```
executing `idris2` terminates with an error. This didn't happen with idris2 Version 0.3.

**To Reproduce**
See above and below.

**Expected behavior**
The REPL should successfully start and present its own prompt

**Additional context**

**Notify maintainers**
@fabianhjr @wchresta

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.48, NixOS, 21.11.20210713.c149772 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210713_eb47889`
 - nixpkgs: `/etc/nix-flake-channels/nixpkgs`

Maintainer information:
```yaml
attribute:
  - idris2
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130310
