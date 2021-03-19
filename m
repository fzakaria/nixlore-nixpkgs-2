From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.ftputil: 5.0.0 -> 5.0.1
Date: Fri, 19 Mar 2021 09:29:10 +0000
Message-ID: <116825.c802685614@nixpkgs.nixlore.dev>
In-Reply-To: <116825@nixpkgs.nixlore.dev>
References: <116825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116825#issuecomment-802685614
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116825` at 63434d0e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.ftputil <https://gist.github.com/70188579d8f927bc005ec92a42dc7936>
- python39Packages.ftputil <https://gist.github.com/e64d7da20ec63b5b33e13e271759f3b6>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/ftputil/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
