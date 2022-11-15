From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wineStable: 7.0 -> 7.0.1
Date: Tue, 15 Nov 2022 15:08:06 +0000
Message-ID: <201315.c1315445685@nixpkgs.nixlore.dev>
In-Reply-To: <201315@nixpkgs.nixlore.dev>
References: <201315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201315#issuecomment-1315445685
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 201315` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- airwave

  15 packages built:

- bottles
- exactaudiocopy
- playonlinux
- q4wine
- wine (winePackages.stableFull)
- wine64 (wine64Packages.stableFull)
- wine64Packages.base (wine64Packages.stable)
- winePackages.fonts (wine64Packages.fonts ,wineWowPackages.fonts)
- wine64Packages.minimal
- winePackages.base (winePackages.stable)
- winePackages.minimal
- wineWowPackages.base (wineWowPackages.stable)
- wineWowPackages.full (wineWowPackages.stableFull)
- wineWowPackages.minimal
- wineasio

The `airwave` failure is the usual `Unfortunately, we cannot download file vstsdk368_08_11_2017_build_121.zip automatically.`.
