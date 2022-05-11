From: "hexop" <hexop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi4: GPIO Access and Hardware Revision Missing
Date: Wed, 11 May 2022 01:04:12 +0000
Message-ID: <122993.c1123067723@nixpkgs.nixlore.dev>
In-Reply-To: <122993@nixpkgs.nixlore.dev>
References: <122993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122993#issuecomment-1123067723
X-GitHub-Login: hexop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Errors with:
> 
> ```
> unpacking channels...
> error: undefined variable 'device-tree_rpi' at /etc/nixos/configuration.nix:67:25
> (use '--show-trace' to show detailed location information)
> building Nix...
> error: undefined variable 'device-tree_rpi' at /etc/nixos/configuration.nix:67:25
> (use '--show-trace' to show detailed location information)
> building the system configuration...
> error: undefined variable 'device-tree_rpi' at /etc/nixos/configuration.nix:67:25
> (use '--show-trace' to show detailed location information)
> ```

I have a ```with pkgs;``` in the top of that file so it should be ```pkgs.device-tree_rpi```
