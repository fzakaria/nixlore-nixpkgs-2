From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reproc: 14.1.0 -> 14.2.2
Date: Thu, 11 Feb 2021 22:47:01 +0000
Message-ID: <112825.c777843396@nixpkgs.nixlore.dev>
In-Reply-To: <112825@nixpkgs.nixlore.dev>
References: <112825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112825#issuecomment-777843396
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112825` at 02351835 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- reproc <https://gist.github.com/6edb22fc10fa86eaaca609d6cbe7c84e>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/reproc/default.nix:25:3:
```
   |
25 |   meta = with lib; {
   |   ^
```
