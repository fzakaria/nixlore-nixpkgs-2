From: "Unkn0wnCat" <Unkn0wnCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-theme-switcher: init at 0.1
Date: Tue, 15 Feb 2022 23:33:46 +0000
Message-ID: <160183.rc807406881@nixpkgs.nixlore.dev>
In-Reply-To: <160183.rc807403953@nixpkgs.nixlore.dev>
References: <160183@nixpkgs.nixlore.dev> <160183.rc807403953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160183#discussion_r807406881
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

In what order is the package supposed to be added? I've tried finding alphabetical order first, but with no success.

Please excuse my question, this is my first time working with/on nix
