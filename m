From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 1.14.3 -> 1.14.4
Date: Sun, 21 Jun 2020 16:46:47 +0000
Message-ID: <91204.rc443236917@nixpkgs.nixlore.dev>
In-Reply-To: <91204.rc443236612@nixpkgs.nixlore.dev>
References: <91204@nixpkgs.nixlore.dev> <91204.rc443236612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91204#discussion_r443236917
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1784,7 +1784,7 @@ in
>  
>    eschalot = callPackage ../tools/security/eschalot { };
>  
> -  esphome = callPackage ../servers/home-assistant/esphome.nix { };
> +  esphome = callPackage ../tools/misc/esphome/default.nix { };

Indeed, thanks.
