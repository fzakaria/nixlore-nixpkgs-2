From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio-client: 2021-03-10T05-59-20Z -> 2021-03-12T03-36-59Z
Date: Sat, 13 Mar 2021 09:16:30 +0000
Message-ID: <116156.c798004295@nixpkgs.nixlore.dev>
In-Reply-To: <116156@nixpkgs.nixlore.dev>
References: <116156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116156#issuecomment-798004295
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116156` at aee836c6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- minio-client <https://gist.github.com/3ca491a3bd168d0de7d7a227452169da>

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/networking/minio-client/default.nix:20:3:
```
   |
20 |   patchPhase = ''
   |   ^
```
