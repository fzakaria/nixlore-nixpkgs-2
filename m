From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] wine: 7.x -> 8.x
Date: Wed, 25 Jan 2023 23:18:45 +0000
Message-ID: <212645.c1404349767@nixpkgs.nixlore.dev>
In-Reply-To: <212645@nixpkgs.nixlore.dev>
References: <212645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212645#issuecomment-1404349767
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The merge https://github.com/NixOS/nixpkgs/pull/212663 triggered a big rebuild for my `nixpkgs-review` after my latest fixup commits, but things were looking good before that.

```
48 packages updated:
airwave exact-audio-copy grapejuice lutris lutris lutris-unwrapped pipelight playonlinux q4wine winbox winePackages.stable (7.0.1 → 8.0) winePackages.minimal (7.0.1 → 8.0) winePackages.unstableFull (7.20 → 8.0) winePackages.unstable (7.20 → 8.0) wine (7.0.1 → 8.0) winePackages.base (7.0.1 → 8.0) winePackages.stableFull (7.0.1 → 8.0) wine-staging (7.20-staging → 8.0-staging) winePackages.staging (7.20-staging → 8.0-staging) winePackages.stagingFull (7.20-staging → 8.0-staging) wineWowPackages.fonts (7.0.1 → 8.0) winePackages.fonts (7.0.1 → 8.0) wine64Packages.fonts (7.0.1 → 8.0) wine-wayland wine-wayland wineWowPackages.base (7.0.1 → 8.0) wineWowPackages.unstableFull (7.20 → 8.0) wineWowPackages.unstable (7.20 → 8.0) wineWowPackages.stableFull (7.0.1 → 8.0) wineWowPackages.stable (7.0.1 → 8.0) wineWowPackages.full (7.0.1 → 8.0) wineWowPackages.minimal (7.0.1 → 8.0) wineWowPackages.stagingFull (7.20-staging → 8.0-staging) wineWowPackages.staging (7.20-staging → 8.0-staging) wine-wow-wayland wine64Packages.unstableFull (7.20 → 8.0) wine64Packages.stableFull (7.0.1 → 8.0) wine64Packages.stable (7.0.1 → 8.0) wine64Packages.minimal (7.0.1 → 8.0) wine64Packages.base (7.0.1 → 8.0) wine64 (7.0.1 → 8.0) wine64Packages.unstable (7.20 → 8.0) wine64Packages.staging (7.20-staging → 8.0-staging) wine64Packages.stagingFull (7.20-staging → 8.0-staging) wine64-wayland wineasio yabridge yabridgectl
[...]
2 packages failed to build:
airwave yabridge

30 packages built:
exactaudiocopy grapejuice lutris lutris-free lutris-unwrapped pipelight playonlinux q4wine winbox wine wine-staging wine-wayland wine64 wine64Packages.base winePackages.fonts wine64Packages.minimal wine64Packages.staging wine64Packages.stagingFull wine64Packages.waylandFull winePackages.base winePackages.minimal winePackages.staging wineWowPackages.base wineWowPackages.full wineWowPackages.minimal wineWowPackages.staging wineWowPackages.stagingFull wineWowPackages.waylandFull wineasio yabridgectl
```
