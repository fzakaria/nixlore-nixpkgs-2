From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.ftputil: 4.0.0 -> 5.0.0
Date: Thu, 18 Feb 2021 02:43:30 +0000
Message-ID: <113542.c781003536@nixpkgs.nixlore.dev>
In-Reply-To: <113542@nixpkgs.nixlore.dev>
References: <113542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113542#issuecomment-781003536
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113542` at 4f672424 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.ftputil <https://gist.github.com/3f410827daa7276cb3087e1dbd3feefe>
- python38Packages.ftputil <https://gist.github.com/b90158742430764a07eedbe1347aeff5>
- python39Packages.ftputil <https://gist.github.com/b389dc314650cb0f564221fa6a319198>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/ftputil/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
