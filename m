From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdu: enable tests and fix version output
Date: Tue, 16 Feb 2021 13:25:45 +0000
Message-ID: <113304.c779835335@nixpkgs.nixlore.dev>
In-Reply-To: <113304@nixpkgs.nixlore.dev>
References: <113304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113304#issuecomment-779835335
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113304` at 3d659902 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gdu <https://gist.github.com/e63aef7f0163bba10698189e1a497747>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/system/gdu/default.nix:20:3:
```
   |
20 |   buildFlagsArray = [ "-ldflags=-s -w -X github.com/dundee/gdu/build.Version=${version}" ];
   |   ^
```
--------

Result of `nixpkgs-review pr 113304` at 3d659902 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- gdu <https://gist.github.com/88f14f607c299131310b892a4e1eed3f>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/tools/system/gdu/default.nix:20:3:
```
   |
20 |   buildFlagsArray = [ "-ldflags=-s -w -X github.com/dundee/gdu/build.Version=${version}" ];
   |   ^
```
