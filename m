From: "tstat" <tstat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS on Raspberry Pi 4 Model B | bluetoothctl issue: No default controller available
Date: Tue, 30 May 2023 22:07:40 +0000
Message-ID: <123725.c1569179959@nixpkgs.nixlore.dev>
In-Reply-To: <123725@nixpkgs.nixlore.dev>
References: <123725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123725#issuecomment-1569179959
X-GitHub-Login: tstat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`raspberry-pi-nix` is comprised solely of nixos modules and does not pin a version of nixpkgs (i.e. `nixpkgs` is not an input to the `raspberry-pi-nix` flake), so I can't guarantee any cache hits. However, I built the kernel and other packages defined in the overlay against nixos-22.11 and pushed that to cachix. The example in the readme now shows the appropriate substituter and trusted key settings.
