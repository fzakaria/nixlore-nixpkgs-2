From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcamera: init at 1.0.0
Date: Tue, 06 Jul 2021 00:31:03 +0000
Message-ID: <129387.c874381293@nixpkgs.nixlore.dev>
In-Reply-To: <129387@nixpkgs.nixlore.dev>
References: <129387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129387#issuecomment-874381293
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129387` at 0772a02b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- libcamera

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/libraries/libcamera/default.nix:31:3:
```
   |
31 |   patchPhase = ''
   |   ^
```
