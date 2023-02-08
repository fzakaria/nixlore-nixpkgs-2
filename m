From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf3_21: don't build tests on 32-bit platforms
Date: Wed, 08 Feb 2023 01:23:38 +0000
Message-ID: <215050.c1421772632@nixpkgs.nixlore.dev>
In-Reply-To: <215050@nixpkgs.nixlore.dev>
References: <215050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215050#issuecomment-1421772632
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: ignore this.

Result of `nixpkgs-review pr 215050` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- exactaudiocopy
- pipelight
- playonlinux
- q4wine
- wine (winePackages.full ,winePackages.stableFull)
- wine-staging (winePackages.stagingFull)
- wine-wayland (winePackages.waylandFull)
- winePackages.unstableFull
- wineWowPackages.full (wineWowPackages.stableFull)
- wineWowPackages.stagingFull
- wineWowPackages.unstableFull
- wineWowPackages.waylandFull

  1 package built:

- mumble_overlay
