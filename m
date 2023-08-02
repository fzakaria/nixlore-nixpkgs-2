From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] uboot: 2023.01 -> 2023.07
Date: Wed, 02 Aug 2023 18:02:16 +0000
Message-ID: <227947.c1662705843@nixpkgs.nixlore.dev>
In-Reply-To: <227947@nixpkgs.nixlore.dev>
References: <227947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227947#issuecomment-1662705843
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone gets stuck (mainly on rockchip boards) after this update, clear the environment.

> [a problem] caused by the switch from "distro boot" to "standard boot" [was that] I had my environment saved to SPI flash, so it was still trying to use the distro boot scripts, but these failed because many commands are not available. I fixed this by resetting the environment

— https://github.com/NixOS/nixpkgs/pull/227947#issuecomment-1528942890


This is quite unlikely, and requires having a saved U-Boot environment in some permanent storage.
