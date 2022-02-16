From: "Unkn0wnCat" <Unkn0wnCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-theme-switcher: init at 0.1
Date: Wed, 16 Feb 2022 00:13:03 +0000
Message-ID: <160183.rc807425059@nixpkgs.nixlore.dev>
In-Reply-To: <160183.rc807403953@nixpkgs.nixlore.dev>
References: <160183@nixpkgs.nixlore.dev> <160183.rc807403953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160183#discussion_r807425059
X-GitHub-Login: Unkn0wnCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34556,4 +34556,6 @@ with pkgs;
>    honeytail = callPackage ../servers/tracing/honeycomb/honeytail { };
>  
>    honeyvent = callPackage ../servers/tracing/honeycomb/honeyvent { };
> +
> +  plasma-theme-switcher = callPackage ../applications/misc/plasma-theme-switcher {};

I've tried to sort it in near a similar application now, I honestly missed the comment first time, sorry for that.

Let me know if the new sorting works! :)
