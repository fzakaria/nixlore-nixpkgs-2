From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-spicified: init
Date: Thu, 04 Feb 2021 17:55:27 +0000
Message-ID: <111946.rc570428620@nixpkgs.nixlore.dev>
In-Reply-To: <111946.patch.4ba5b6e107e0@nixpkgs.nixlore.dev>
References: <111946@nixpkgs.nixlore.dev> <111946.patch.4ba5b6e107e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111946#discussion_r570428620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24867,6 +24867,10 @@ in
>  
>    spotify = callPackage ../applications/audio/spotify/wrapper.nix { };
>  
> +  spotify-spicified = callPackage ../applications/audio/spotify-spicified (config.spotify-spicified or {});

I am not sure if the config here is correct.
