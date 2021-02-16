From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio-client: 2021-02-10T07-32-57Z -> 2021-02-14T04-28-06Z
Date: Tue, 16 Feb 2021 09:23:36 +0000
Message-ID: <113281.c779701451@nixpkgs.nixlore.dev>
In-Reply-To: <113281@nixpkgs.nixlore.dev>
References: <113281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113281#issuecomment-779701451
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113281` at cf6075bc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- minio-client <https://gist.github.com/d40b9ed628a64fdac530206c0ec2674d>

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/networking/minio-client/default.nix:20:3:
```
   |
20 |   patchPhase = ''
   |   ^
```
