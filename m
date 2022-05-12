From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wine{Unstable,Staging}: 7.4 -> 7.8; winetricks: 20210825 -> 20220411
Date: Thu, 12 May 2022 17:02:23 +0000
Message-ID: <170943.c1125225948@nixpkgs.nixlore.dev>
In-Reply-To: <170943@nixpkgs.nixlore.dev>
References: <170943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170943#issuecomment-1125225948
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 170943` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  25 packages built:

- grapejuice
- lutris
- lutris-free
- lutris-unwrapped
- pipelight
- protontricks
- winbox
- wine-staging (winePackages.stagingFull)
- wine-wayland (winePackages.waylandFull)
- wine64Packages.staging
- wine64Packages.stagingFull
- wine64Packages.unstable
- wine64Packages.unstableFull
- wine64Packages.waylandFull
- winePackages.staging
- winePackages.unstable
- winePackages.unstableFull
- wineWowPackages.staging
- wineWowPackages.stagingFull
- wineWowPackages.unstable
- wineWowPackages.unstableFull
- wineWowPackages.waylandFull
- winetricks
- yabridge
- yabridgectl

Built this using only 2 cores per build, that seems to sidestep the dlltool issue sufficiently.
