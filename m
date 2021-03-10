From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclap: 1.2.2 -> 1.2.3
Date: Wed, 10 Mar 2021 03:23:12 +0000
Message-ID: <115673.c794804856@nixpkgs.nixlore.dev>
In-Reply-To: <115673@nixpkgs.nixlore.dev>
References: <115673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115673#issuecomment-794804856
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115673` at a7dd3f0a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tclap <https://gist.github.com/2f4d6bb719de20e51774b0ff80141968>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/tclap/default.nix:11:3:
```
   |
11 |   meta = with lib; {
   |   ^
```
