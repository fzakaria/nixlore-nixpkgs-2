From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi4: GPIO Access and Hardware Revision Missing
Date: Fri, 14 May 2021 15:15:41 +0000
Message-ID: <122993.c841307410@nixpkgs.nixlore.dev>
In-Reply-To: <122993@nixpkgs.nixlore.dev>
References: <122993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122993#issuecomment-841307410
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also ran into that problem. I think the hardware revision problem is connected to the fact that NIxOS runs a vanilla kernel per default and not the (highly patched) kernel from the raspberry foundation. Did you try to run the raspberry pi kernel?
I.e.: `boot.kernelPackages = pkgs.linuxPackages_rpi4;` in the `configuration.nix`.

CC @samueldr
