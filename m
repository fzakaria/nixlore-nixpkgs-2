From: "Raagh" <Raagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Mon, 02 May 2022 21:58:44 +0000
Message-ID: <161788.c1115411555@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1115411555
X-GitHub-Login: Raagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > For the change to be uncontroversial, it would be best to have the "No Desktop" option reflect the current default config. We can still discuss to change it there afterwards.
> 
> I'll change it for now. But maybe I was wrong in thinking this, but I thought of the "No Desktop" option as more of a "Install a desktop or window manager later", so I could imagine a case where someone perhaps wanted to install Sway on their laptop, so they choose the "No Desktop" option. But once they boot, they have no way of connecting to wifi, so now they need to find a wired connection if they have any, or boot to the install ISO again and chroot, at which point the installer hasn't really served it's purpose. So maybe not great since installs potentially unwanted packages, but in my opinion, probably a better user experience to have it as a default (just from the graphical installer). But I'll change it for now to avoid controversy

This is exactly my use-case:

First time installing nixos, using one of your gnome images (with calamares), choose no desktop, installed bspwm afterwards. It was very helpful to have sound and networking out of the box as It was one thing I did not have to search on my first boot. Just went ahead installing packages and downloading my configs. I am extremely happy with the result on my xps 9310.
