From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 4 SD card image broken on master
Date: Fri, 07 May 2021 20:05:00 +0000
Message-ID: <111683.c834741113@nixpkgs.nixlore.dev>
In-Reply-To: <111683@nixpkgs.nixlore.dev>
References: <111683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111683#issuecomment-834741113
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've merged https://github.com/NixOS/nixpkgs/pull/121720 that fixes this issue.

Once it [reaches the channels](https://status.nixos.org) you can [download it via Hydra](https://hydra.nixos.org/job/nixos/trunk-combined/nixos.sd_image_new_kernel.aarch64-linux).

You can build it on nixpkgs master using `nix-build -A sd_image_new_kernel.aarch64-linux nixos/release.nix`.
