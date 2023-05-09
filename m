From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [suggestion/idea]: would it be better to base not on stdenv but on one that is based on llvm/clang?
Date: Tue, 09 May 2023 08:11:08 +0000
Message-ID: <230829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230829
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paveloom 

Great to see this in `nixpkgs`!
I just wanted to test-drive `codon` and noticed the derivation is based on `stdenv`, which AFAIK depends on `gcc` etc, which is arguably not needed. If this derivation would instead be based on `llvm/clang` it would probably not only avoid unnecessary deps but at the same time avoid hard-coded/manual setting of `DCMAKE_...` (not 100% sure though)?

I'm doing something similar for a `mkShell` [here](https://github.com/ppenguin/nixenvs/blob/main/dev/devshell-flutter-go.nix) which could probably work the same for `mkDerivation`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230829
