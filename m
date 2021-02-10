From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: 2.0.7 -> 2.0.8
Date: Wed, 10 Feb 2021 01:00:50 +0000
Message-ID: <112604.c776354034@nixpkgs.nixlore.dev>
In-Reply-To: <112604@nixpkgs.nixlore.dev>
References: <112604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112604#issuecomment-776354034
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112604` at 0d011086 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- dune-release <https://gist.github.com/f3969b75e3fe82e6217a62605028824f>
- opam <https://gist.github.com/2b9da899aba4313b1a3b683fbcf30767>
- opam-installer <https://gist.github.com/1b40e842c54a4c239eb5d95b3a0bfa88>

  2 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/development/tools/ocaml/opam/default.nix:113:3:
```
    |
113 |   meta = with lib; {
    |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/tools/ocaml/opam/default.nix:85:15:
```
   |
85 |   patches = [ ./opam-shebangs.patch ];
   |               ^
```
