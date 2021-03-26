From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php73Extensions.pcov: 1.0.6 -> 1.0.8
Date: Fri, 26 Mar 2021 03:51:28 +0000
Message-ID: <117651.c807916160@nixpkgs.nixlore.dev>
In-Reply-To: <117651@nixpkgs.nixlore.dev>
References: <117651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117651#issuecomment-807916160
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117651` at 7d8b4f8b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- php73Extensions.pcov
- php74Extensions.pcov
- php80Extensions.pcov

  1 suggestion:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/development/php-packages/pcov/default.nix:11:3:
```
   |
11 |   meta.maintainers = lib.teams.php.members;
   |   ^
```
