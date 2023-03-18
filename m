From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tests.cc-multilib-clang fails
Date: Sat, 18 Mar 2023 19:12:57 +0000
Message-ID: <221891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221891
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
cc-multilib-test> checking whether compiler builds valid 32bit C++ binaries... /nix/store/lm7bpsys535kxfljlkpw23l9k3rvbsgl-cxx-main.cc:1:10: fatal error: 'iostream' file not found
cc-multilib-test> #include <iostream>
cc-multilib-test>          ^~~~~~~~~~
cc-multilib-test> 1 error generated.
```
tests.cc-multilib-clang

https://github.com/NixOS/nixpkgs/blob/master/pkgs/test/cc-wrapper/multilib.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221891
