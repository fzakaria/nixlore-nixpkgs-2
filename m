From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethash: 0.7.0 -> 0.7.1
Date: Fri, 27 Aug 2021 09:16:36 +0000
Message-ID: <135860.c907056137@nixpkgs.nixlore.dev>
In-Reply-To: <135860@nixpkgs.nixlore.dev>
References: <135860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135860#issuecomment-907056137
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135860` at cac8c4fe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ethash

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/ethash/default.nix:44:5:
```
   |
44 |     maintainers = with maintainers; [ ];
   |     ^
```
--------

Result of `nixpkgs-review pr 135860` at cac8c4fe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- ethminer (ethminer-cuda)

  2 packages built successfully:

- ethash
- ethminer-free

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/ethash/default.nix:44:5:
```
   |
44 |     maintainers = with maintainers; [ ];
   |     ^
```
