From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Typing stubs for home-assistant type checks
Date: Wed, 22 Feb 2023 23:12:35 +0000
Message-ID: <217763.rc1115080388@nixpkgs.nixlore.dev>
In-Reply-To: <217763.rc1115076485@nixpkgs.nixlore.dev>
References: <217763@nixpkgs.nixlore.dev> <217763.rc1115076485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217763#discussion_r1115080388
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4378,6 +4378,8 @@ self: super: with self; {
>  
>    homeassistant-pyozw = callPackage ../development/python-modules/homeassistant-pyozw { };
>  
> +  homeassistant-stubs = callPackage ../servers/home-assistant/stubs.nix { };

I have a slight preference for keeping home-assistant packages more tightly grouped together, but not a strong opinion either.
