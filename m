From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.packageurl: init at 0.9.4
Date: Thu, 18 Feb 2021 13:47:04 +0000
Message-ID: <113597.c781354941@nixpkgs.nixlore.dev>
In-Reply-To: <113597@nixpkgs.nixlore.dev>
References: <113597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113597#issuecomment-781354941
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113597` at 8f7ff002 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.packageurl-python <https://gist.github.com/f51a0e3fbd03ed72aaea16762eda8cf7>
- python38Packages.packageurl-python <https://gist.github.com/787a0c266a8c8081207af0cd175fc250>
- python39Packages.packageurl-python <https://gist.github.com/2bdc569ef35188761dce210ef1b5f787>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/packageurl-python/default.nix:12:3:
```
   |
12 |   meta = with lib; {
   |   ^
```
