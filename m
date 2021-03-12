From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.WSME: 0.10.0 -> 0.10.1
Date: Fri, 12 Mar 2021 21:09:24 +0000
Message-ID: <116098.c797756919@nixpkgs.nixlore.dev>
In-Reply-To: <116098@nixpkgs.nixlore.dev>
References: <116098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116098#issuecomment-797756919
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116098` at c8c4e408 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- python38Packages.WSME <https://gist.github.com/a48f0e9c2606a7f5f6c841f6e599968f>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/WSME/default.nix:61:3:
```
   |
61 |   meta = with lib; {
   |   ^
```
