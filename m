From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.broadlink: 0.16.0 -> 0.17.0
Date: Fri, 12 Mar 2021 23:08:43 +0000
Message-ID: <116113.c797806139@nixpkgs.nixlore.dev>
In-Reply-To: <116113@nixpkgs.nixlore.dev>
References: <116113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116113#issuecomment-797806139
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116113` at 6774bdda run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- broadlink-cli <https://gist.github.com/d71d40744337990f75ef6eaff2b92b90>
- python38Packages.broadlink <https://gist.github.com/25390e83ff8529b0d80d4d4cbd049ec2>
- python39Packages.broadlink <https://gist.github.com/bc23a9d502cdf2b231def2d529c25f86>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/broadlink/default.nix:23:3:
```
   |
23 |   meta = with lib; {
   |   ^
```
