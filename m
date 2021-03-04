From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yara: 4.0.1 -> 4.0.5
Date: Thu, 04 Mar 2021 14:42:52 +0000
Message-ID: <115084.c790667405@nixpkgs.nixlore.dev>
In-Reply-To: <115084@nixpkgs.nixlore.dev>
References: <115084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115084#issuecomment-790667405
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115084` at a30bbce1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- yara <https://gist.github.com/e0e93f152e9c63d0a8561ad87df33e7e>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/security/yara/default.nix:40:3:
```
   |
40 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 115084` at a30bbce1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- yara <https://gist.github.com/16654e4b552de48c77b580277f19686d>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/security/yara/default.nix:40:3:
```
   |
40 |   meta = with lib; {
   |   ^
```
