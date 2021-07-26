From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opam: 2.0.8 -> 2.1.0
Date: Mon, 26 Jul 2021 22:56:00 +0000
Message-ID: <131572.c887080966@nixpkgs.nixlore.dev>
In-Reply-To: <131572@nixpkgs.nixlore.dev>
References: <131572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131572#issuecomment-887080966
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131572` at e7121571 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- dune-release <https://gist.github.com/23997b6eaf969dedaeaeb79ce6b30b9a>

  2 packages built successfully:

- opam
- opam-installer

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131572` at e7121571 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- dune-release <https://gist.github.com/a8783eb73c5c8f7e4ba8933652bf0536>

  2 packages built successfully:

- opam
- opam-installer

  2 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/tools/ocaml/opam/default.nix:129:3:
```
    |
129 |   meta = with lib; {
    |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/tools/ocaml/opam/default.nix:101:15:
```
    |
101 |   patches = [ ./opam-shebangs.patch ];
    |               ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
