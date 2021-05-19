From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xh: add shell completion, xhs symlink
Date: Wed, 19 May 2021 23:07:07 +0000
Message-ID: <123738.c844555856@nixpkgs.nixlore.dev>
In-Reply-To: <123738@nixpkgs.nixlore.dev>
References: <123738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123738#issuecomment-844555856
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123738` at e1bafdbe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- tests.trivial
- xh

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`checkFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/networking/xh/default.nix:24:3:
```
   |
24 |   checkFlagsArray = [ "--skip=basic_options" ];
   |   ^
```
--------

Result of `nixpkgs-review pr 123738` at 9ed45e50 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xh
