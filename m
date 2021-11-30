From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradioPackages.grnet: init for gr 3.8, 3.9
Date: Tue, 30 Nov 2021 19:40:04 +0000
Message-ID: <147847.rc759602652@nixpkgs.nixlore.dev>
In-Reply-To: <147847.patch.5bd4d4ac45c1@nixpkgs.nixlore.dev>
References: <147847@nixpkgs.nixlore.dev> <147847.patch.5bd4d4ac45c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147847#discussion_r759602652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/gnuradio-packages.nix b/pkgs/top-level/gnuradio-packages.nix
> @@ -45,4 +45,6 @@ in {
>  
>    limesdr = callPackage ../development/gnuradio-modules/limesdr/default.nix { };
>  
> +  grnet = callPackage ../development/gnuradio-modules/grnet/default.nix { };

Please sort this entry.
