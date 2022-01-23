From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: Remove bundled libraries
Date: Sun, 23 Jan 2022 12:35:50 +0000
Message-ID: <155536.c1019476322@nixpkgs.nixlore.dev>
In-Reply-To: <155536@nixpkgs.nixlore.dev>
References: <155536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155536#issuecomment-1019476322
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 155536` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- airwave

  19 packages built:

- grapejuice
- pipelight
- playonlinux
- q4wine
- winbox
- wine (winePackages.stableFull ,winePackages.unstableFull)
- wine-staging (winePackages.stagingFull)
- wine64 (wine64Packages.stableFull ,wine64Packages.unstableFull)
- wine64Packages.base (wine64Packages.stable ,wine64Packages.unstable)
- wine64Packages.staging
- wine64Packages.stagingFull
- winePackages.base (winePackages.stable ,winePackages.unstable)
- winePackages.staging
- wineWowPackages.base (wineWowPackages.stable ,wineWowPackages.unstable)
- wineWowPackages.full (wineWowPackages.stableFull ,wineWowPackages.unstableFull)
- wineWowPackages.staging
- wineWowPackages.stagingFull
- yabridge
- yabridgectl

airware failure: `Unfortunately, we cannot download file vstsdk368_08_11_2017_build_121.zip automatically.`
