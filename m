From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xh: 0.5.0 -> 0.7.0, rename from ht-rust
Date: Sat, 13 Feb 2021 01:03:31 +0000
Message-ID: <112952.c778535058@nixpkgs.nixlore.dev>
In-Reply-To: <112952@nixpkgs.nixlore.dev>
References: <112952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112952#issuecomment-778535058
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112952` at ad93c482 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- xh <https://gist.github.com/dffc0ddb4a2da517251ed970d4fac39c>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`checkFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/networking/xh/default.nix:18:3:
```
   |
18 |   checkFlagsArray = [ "--skip=basic_options" ];
   |   ^
```
