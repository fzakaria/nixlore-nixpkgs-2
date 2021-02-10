From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: 2.0.7 -> 2.0.8
Date: Wed, 10 Feb 2021 01:01:04 +0000
Message-ID: <112604.c776354117@nixpkgs.nixlore.dev>
In-Reply-To: <112604@nixpkgs.nixlore.dev>
References: <112604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112604#issuecomment-776354117
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112604` at 0d011086 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- dune-release <https://gist.github.com/ea40e1845efff1dd1b9a37d585cd3ce8>
- opam <https://gist.github.com/f90d77186a4a20e884c1a37a08583b69>
- opam-installer <https://gist.github.com/b2dbc935cdd800f645c70a6605da6c8f>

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
