From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: disable glibc<->libgcc circularity workaround for windows and LLVM
Date: Thu, 13 Jul 2023 13:27:30 +0000
Message-ID: <243249.c1634245498@nixpkgs.nixlore.dev>
In-Reply-To: <243249@nixpkgs.nixlore.dev>
References: <243249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243249#issuecomment-1634245498
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
1 package failed to build:
pkgsLLVM.stdenv

47 packages built:
dxvk dxvk.bin dxvk.lib exactaudiocopy grapejuice grapejuice.dist pipelight playonlinux q4wine vkd3d vkd3d-proton winbox wine wine-staging wine-wayland wine64 wine64Packages.base wine64Packages.stagin
g wine64Packages.stagingFull wine64Packages.unstable wine64Packages.unstableFull wine64Packages.wayland wine64Packages.waylandFull winePackages.base winePackages.staging winePackages.unstable winePac
kages.unstableFull winePackages.wayland wineWow64Packages.base wineWow64Packages.full wineWow64Packages.staging wineWow64Packages.stagingFull wineWow64Packages.unstable wineWow64Packages.unstableFull
 wineWow64Packages.wayland wineWow64Packages.waylandFull wineWowPackages.base wineWowPackages.full wineWowPackages.staging wineWowPackages.stagingFull wineWowPackages.unstable wineWowPackages.unstabl
eFull wineWowPackages.wayland wineWowPackages.waylandFull wineasio yabridge yabridgectl
```
