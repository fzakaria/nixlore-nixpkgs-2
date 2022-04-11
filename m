From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskell.compiler.ghc865Binary: add powerpc64le bootstrap
Date: Mon, 11 Apr 2022 03:01:09 +0000
Message-ID: <168213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168213
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Marked as draft until staging reopens on 2022-May-15.~~

###### Description of changes

This PR adds the ghc 8.6.5 bootstrap binaries for powerpc64le, as recommended by @sternenseemann here:

  https://github.com/NixOS/nixpkgs/pull/168113#issuecomment-1094454646


###### Things done

- Built on platform(s)
  - [X] powerpc64le-linux
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/168213
base-commit: f031dafcc83f08a137e50569d77a51873ebf28ac
