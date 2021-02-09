From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.hvac: 0.10.7 -> 0.10.8
Date: Tue, 09 Feb 2021 05:24:22 +0000
Message-ID: <112463.c775673952@nixpkgs.nixlore.dev>
In-Reply-To: <112463@nixpkgs.nixlore.dev>
References: <112463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112463#issuecomment-775673952
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112463` at d78b3740 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.hvac <https://gist.github.com/72c2e08b910b27fbd5e3824c21da872c>
- python38Packages.hvac <https://gist.github.com/9a6631d6860509743c896accaa75ad6f>
- python39Packages.hvac <https://gist.github.com/ec8011e2400f284eaaa009d2097e9cc6>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/hvac/default.nix:19:3:
```
   |
19 |   meta = with lib; {
   |   ^
```
