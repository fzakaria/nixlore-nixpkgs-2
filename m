From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] installer: split sd cards -> base for bespoke sd images
Date: Sat, 20 Feb 2021 02:22:15 +0000
Message-ID: <110827.c782525723@nixpkgs.nixlore.dev>
In-Reply-To: <110827@nixpkgs.nixlore.dev>
References: <110827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110827#issuecomment-782525723
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not really sure what you mean. If someone doesn't already have another aarch64 machine, how would they install NixOS without downloading one of the prebuilt images? Modern aarch64 SBCs are also pretty capable builders, not necessarily the RPi <=3, but certainly the RPi 4, or RK3328/RK3399 boards (which can use the prebuilt installer image as well if you manually install the bootloader).

I definitley failed with pi3, indeed. I was hoping that nix proper cross building would save me here. It might also be slightly more convenient to work off my powerful workstation.

Actually, the driving use case for this PR is to explore cross build in the context of https://github.com/divnix/devos/issues/72

I'm not actually trying to dismiss the installer version. I can imagine that cross builds are actually more user friendly and convenient, though.
