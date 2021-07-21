From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmic: 2.9.7 -> 2.9.8
Date: Wed, 21 Jul 2021 00:50:01 +0000
Message-ID: <130875.c883801580@nixpkgs.nixlore.dev>
In-Reply-To: <130875@nixpkgs.nixlore.dev>
References: <130875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130875#issuecomment-883801580
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130875` at cca25fe1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- darktable
- gmic

--------

Result of `nixpkgs-review pr 130875` at cca25fe1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- darktable

  1 package built successfully:

- gmic

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/graphics/gmic/default.nix:50:3:
```
   |
50 |   meta = with lib; {
   |   ^
```
