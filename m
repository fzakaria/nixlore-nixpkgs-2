From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamenetworkingsockets: 1.2.0 -> 1.3.0
Date: Wed, 02 Jun 2021 23:41:55 +0000
Message-ID: <125435.c853451736@nixpkgs.nixlore.dev>
In-Reply-To: <125435@nixpkgs.nixlore.dev>
References: <125435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125435#issuecomment-853451736
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125435` at 87181aa5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- gamenetworkingsockets
- soldat-unstable

  1 suggestion:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`cmakeFlags` cannot contain spaces, please use `cmakeFlagsArray` in Bash.

Near pkgs/development/libraries/gamenetworkingsockets/default.nix:16:3:
```
   |
16 |   cmakeFlags = [ "-G Ninja" ];
   |   ^
```
--------

Result of `nixpkgs-review pr 125435` at 87181aa5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gamenetworkingsockets
