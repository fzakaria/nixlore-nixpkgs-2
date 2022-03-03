From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Thu, 03 Mar 2022 18:03:27 +0000
Message-ID: <161788.rc818924482@nixpkgs.nixlore.dev>
In-Reply-To: <161788.rc817109215@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev> <161788.rc817109215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#discussion_r818924482
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
> @@ -35,7 +35,7 @@ with lib;
>    # Enable sound in graphical iso's.
>    hardware.pulseaudio.enable = true;
>  
> -  environment.systemPackages = [
> +  environment.defaultPackages = [

yes. but people who would like to manually install might want to have nano and rsync
