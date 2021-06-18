From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-cache: 0.6.2 -> 0.6.3
Date: Fri, 18 Jun 2021 12:46:18 +0000
Message-ID: <127342.c864012383@nixpkgs.nixlore.dev>
In-Reply-To: <127342@nixpkgs.nixlore.dev>
References: <127342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127342#issuecomment-864012383
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127342` at f7ad37aa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cargo-cache

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`checkFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/development/tools/rust/cargo-cache/default.nix:18:3:
```
   |
18 |   checkFlagsArray = [ "offline_tests" ];
   |   ^
```
--------

Result of `nixpkgs-review pr 127342` at f7ad37aa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cargo-cache

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`checkFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/development/tools/rust/cargo-cache/default.nix:18:3:
```
   |
18 |   checkFlagsArray = [ "offline_tests" ];
   |   ^
```
