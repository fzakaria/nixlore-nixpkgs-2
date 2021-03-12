From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.ftputil: 4.0.0 -> 5.0.0
Date: Fri, 12 Mar 2021 19:23:03 +0000
Message-ID: <116087.c797701339@nixpkgs.nixlore.dev>
In-Reply-To: <116087@nixpkgs.nixlore.dev>
References: <116087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116087#issuecomment-797701339
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116087` at cfca91dc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.ftputil <https://gist.github.com/d39cad0e0984da5b9543e99ebfb43437>
- python39Packages.ftputil <https://gist.github.com/17bd79d8ff0a84dc70f212a34b3abc28>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/ftputil/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
