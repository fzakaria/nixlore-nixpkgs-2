From: "hydridity" <hydridity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma: Install Discover by default
Date: Wed, 06 Sep 2023 22:14:27 +0000
Message-ID: <107988.c1709196738@nixpkgs.nixlore.dev>
In-Reply-To: <107988@nixpkgs.nixlore.dev>
References: <107988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107988#issuecomment-1709196738
X-GitHub-Login: hydridity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi everyone,
> 
> I am surprised to see this issue marked as closed; a new install of NixOS 23.05 from the [Plasma Desktop ISO](https://channels.nixos.org/nixos-23.05/latest-nixos-plasma5-x86_64-linux.iso) still results in the broken KDE Discover link in the default taskbar, and KDE Discover is not installed.
> 
> Furthermore, it would be good to investigate whether we should include KDE Discover by default, as it may facilitate Flatpak installations for new users.

Oh I was lowkey wondering the entire time what that broken link was referring to.

Maybe it would be a good idea to include it as an option in the GUI Installer same way as the allowUnfree is, with warning that it can be used to install flatpak but cant be used to install regular packages
