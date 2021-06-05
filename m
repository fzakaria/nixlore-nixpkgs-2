From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome-terminal does not start
Date: Sat, 05 Jun 2021 18:21:01 +0000
Message-ID: <125823.c855277116@nixpkgs.nixlore.dev>
In-Reply-To: <125823@nixpkgs.nixlore.dev>
References: <125823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125823#issuecomment-855277116
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It requires a systemd service so you will need to make home-manager 
install it to proper place.

On So, čen 5 2021 at 10:26:28 -0700, piegames 
***@***.***> wrote:
> Describe the bug
>  When I run Gnome Terminal, I get # Error creating terminal: The name 
> org.gnome.Terminal was not provided by any .service files.
> 
> To Reproduce
>  Steps to reproduce the behavior:
> 
> nix-shell -p gnome.gnome-terminal --run "gnome-terminal"
> Additional context
>  I am on Arch Linux and have installed Gnome Terminal via nix-shell 
> or home-manager. This may be causing the issue, but I'm not sure.
> 
> Notify maintainers
> @NixOS/gnome
> 
> Metadata
> 
> system: "x86_64-linux" host os: Linux 5.12.9-arch1-1, Arch Linux, 
> noversion multi-user?: no sandbox: yes version: nix-env (Nix) 2.3.10 
> channels(piegames): "nixpkgs-21.05.740.aa576357673, 
> nixpkgs-unstable-21.11pre293818.afdb5675a18" nixpkgs: 
> /home/piegames/.nix-defexpr/channels/nixpkgs
> Maintainer information:
> 
> # a list of nixpkgs attributes affected by the problem
> attribute:
> # a list of nixos modules affected by the problem
> module:
> —
> You are receiving this because you are on a team that was mentioned.
> Reply to this email directly, view it on GitHub, or unsubscribe.
>
