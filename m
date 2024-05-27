From: "krovuxdev" <krovuxdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Mon, 27 May 2024 05:48:47 +0000
Message-ID: <259641.c2132688656@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-2132688656
X-GitHub-Login: krovuxdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Development of modules is happening in https://github.com/lilyinstarlight/nixos-cosmic
> > > I also want to test for COSMIC, I will try daily driving and see if there are any issues with the nix package or any of that such.
> > > @MrGamerDoesGames
> 
> Hello! I'm trying to set up the flake. This is my first time working with flakes. I copied the flake text into flake.nix, saved it, (in my /etc/nixos directory), and ran 'sudo nixos rebuild --switch'. It downloaded successfully, and I put the "desktopManager" thing in my nix config, but now when I try to run the command I get this error message, and it fails:
> 
> `error: flake 'path:/etc/nixos' does not provide attribute 'packages.x86_64-linux.nixosConfigurations."NixOSurface".config.system.build.nixos-rebuild', 'legacyPackages.x86_64-linux.nixosConfigurations."NixOSurface".config.system.build.nixos-rebuild' or 'nixosConfigurations."NixOSurface".config.system.build.nixos-rebuild'`
> 
> nix flake update in the directory doesn't work either. I'm sorry if I'm just making some noob mistake or something. I can send screenshots or logs if needed.

this is use command `sudo nixos-rebuild switch .` or  `sudo nixos-rebuild switch --flake .`  for  build you system, because your command `sudo nixos build --switch` is to build binary
