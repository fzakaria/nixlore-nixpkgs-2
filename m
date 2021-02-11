From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio-client: 2021-01-30T00-50-42Z -> 2021-02-10T07-32-57Z
Date: Thu, 11 Feb 2021 19:42:15 +0000
Message-ID: <112808.c777742685@nixpkgs.nixlore.dev>
In-Reply-To: <112808@nixpkgs.nixlore.dev>
References: <112808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112808#issuecomment-777742685
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112808` at cca32809 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- minio-client <https://gist.github.com/6c454178d31658abb3ead0c3697a5f26>

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/networking/minio-client/default.nix:20:3:
```
   |
20 |   patchPhase = ''
   |   ^
```
