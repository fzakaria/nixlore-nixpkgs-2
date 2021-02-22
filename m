From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 6.30.0 -> 6.31.0
Date: Mon, 22 Feb 2021 10:55:48 +0000
Message-ID: <113990.c783287214@nixpkgs.nixlore.dev>
In-Reply-To: <113990@nixpkgs.nixlore.dev>
References: <113990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113990#issuecomment-783287214
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113990` at 34787ff0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- pmd <https://gist.github.com/0f04ce5e81cf5c82aff624210e3e0271>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/analysis/pmd/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
