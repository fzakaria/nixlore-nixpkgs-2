From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: use pkgs.cairo instead of bundled version
Date: Sat, 03 Apr 2021 00:31:03 +0000
Message-ID: <118372.c812765063@nixpkgs.nixlore.dev>
In-Reply-To: <118372@nixpkgs.nixlore.dev>
References: <118372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118372#issuecomment-812765063
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118372` at 91317794 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- vmware-horizon-client

  2 suggestions:

- warning: unused-argument

Unused argument: `libxslt`.
Near pkgs/applications/networking/remote/vmware-horizon-client/default.nix:32:3:
```
   |
32 | , libxslt
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/networking/remote/vmware-horizon-client/default.nix:138:3:
```
    |
138 |   installPhase = ''
    |   ^
```
