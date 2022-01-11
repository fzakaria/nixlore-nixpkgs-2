From: "blanky0230" <blanky0230@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tuxedo-keyboard module isn't loaded after install
Date: Tue, 11 Jan 2022 10:09:17 +0000
Message-ID: <154483.c1009793724@nixpkgs.nixlore.dev>
In-Reply-To: <154483@nixpkgs.nixlore.dev>
References: <154483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154483#issuecomment-1009793724
X-GitHub-Login: blanky0230
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there :) 
There's a module for the tuxedo-keyboard as well. Did you try to enable that instead of adding the package?
add  `hardware.tuxedo-keyboard.enable = true;`  to your configuration.nix.

That module should allow you to set modes and RGB colors via boot.kernelParams as well. There should be no need to add the Package directly since that would be handled by the module as soon as it's enabled.

see: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/hardware/tuxedo-keyboard.nix
