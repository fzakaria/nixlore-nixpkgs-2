From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcipher: 4.4.2 -> 4.4.3
Date: Tue, 09 Mar 2021 17:47:55 +0000
Message-ID: <115568.c794224318@nixpkgs.nixlore.dev>
In-Reply-To: <115568@nixpkgs.nixlore.dev>
References: <115568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115568#issuecomment-794224318
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115568` at a20706a6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- retroshare

  4 packages built:

- kmymoney <https://gist.github.com/960efed06419f92cd186d0178afd32e7>
- python38Packages.pysqlcipher3 <https://gist.github.com/5ca585266d15ffbb177a4c2516aa1d18>
- qtox <https://gist.github.com/c498576e3a202e183b0d5a703456b9d0>
- sqlcipher <https://gist.github.com/0bad7f780c5905e15c2bb46a74c86b5c>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/sqlcipher/default.nix:31:3:
```
   |
31 |   meta = with lib; {
   |   ^
```
