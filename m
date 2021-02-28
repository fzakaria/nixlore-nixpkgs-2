From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.alerta: 8.3.0 -> 8.4.0
Date: Sun, 28 Feb 2021 03:58:18 +0000
Message-ID: <114610.c787316201@nixpkgs.nixlore.dev>
In-Reply-To: <114610@nixpkgs.nixlore.dev>
References: <114610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114610#issuecomment-787316201
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114610` at b2629734 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.alerta <https://gist.github.com/eb31f7f835c82ed8c750992abc52b93a>
- python38Packages.alerta <https://gist.github.com/c8b6f806f78f196cc64562076533e364>
- python39Packages.alerta <https://gist.github.com/c5087605af24388c5a6e15e45b3362c4>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/alerta/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
