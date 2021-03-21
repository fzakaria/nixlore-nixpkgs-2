From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xh: 0.7.0 -> 0.9.1
Date: Sun, 21 Mar 2021 06:23:01 +0000
Message-ID: <117097.c803520343@nixpkgs.nixlore.dev>
In-Reply-To: <117097@nixpkgs.nixlore.dev>
References: <117097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117097#issuecomment-803520343
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117097` at 1a020c7b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xh <https://gist.github.com/259cea6d70a250f640c7868dec98b635>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`checkFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/networking/xh/default.nix:23:3:
```
   |
23 |   checkFlagsArray = [ "--skip=basic_options" ];
   |   ^
```
--------

Result of `nixpkgs-review pr 117097` at 1a020c7b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xh <https://gist.github.com/8d9d2c7e013779a799bb276235f91e40>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`checkFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/networking/xh/default.nix:23:3:
```
   |
23 |   checkFlagsArray = [ "--skip=basic_options" ];
   |   ^
```
