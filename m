From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-cache: 0.6.1 -> 0.6.2
Date: Mon, 17 May 2021 10:22:39 +0000
Message-ID: <123346.c842207329@nixpkgs.nixlore.dev>
In-Reply-To: <123346@nixpkgs.nixlore.dev>
References: <123346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123346#issuecomment-842207329
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123346` at 13300901 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 123346` at 13300901 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
