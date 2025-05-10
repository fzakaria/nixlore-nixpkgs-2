From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building a NixOS system with the linux_rpi* kernels fails with `Module ... not found in directory`
Date: Sat, 10 May 2025 16:05:00 +0000
Message-ID: <154163.c2868994145@nixpkgs.nixlore.dev>
In-Reply-To: <154163@nixpkgs.nixlore.dev>
References: <154163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154163#issuecomment-2868994145
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another workaround is to set `hardware.enableAllHardware = lib.mkForce false;` so that `sun4i-drm` will not be included. `enableAllHardware` is set `true` in `sd-image.nix`.
