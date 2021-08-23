From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcouchbase: 3.2.0 -> 3.2.1
Date: Mon, 23 Aug 2021 08:56:30 +0000
Message-ID: <135188.c903573432@nixpkgs.nixlore.dev>
In-Reply-To: <135188@nixpkgs.nixlore.dev>
References: <135188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135188#issuecomment-903573432
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135188` at 42ee0e6c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- libcouchbase
- php74Extensions.couchbase
- php80Extensions.couchbase

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libcouchbase/default.nix:24:3:
```
   |
24 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 135188` at 42ee0e6c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- libcouchbase
