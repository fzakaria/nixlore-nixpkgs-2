From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] New tools
Date: Sun, 14 Mar 2021 17:18:40 +0000
Message-ID: <116283.c798944207@nixpkgs.nixlore.dev>
In-Reply-To: <116283@nixpkgs.nixlore.dev>
References: <116283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116283#issuecomment-798944207
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116283` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

6 packages built:

- castxml
- m2r
- md4c
- python38Packages.pygccxml
- python39Packages.pygccxml
- xmldiff

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

castxml:

warning: build-tools-in-build-inputs
llvm is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/development/tools/castxml/default.nix:37:3:
```
   |
37 |   buildInputs = [
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md
