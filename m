From: "ebbertd" <ebbertd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owncloud-client: 2.8.4 -> 2.9.0
Date: Mon, 13 Sep 2021 07:20:26 +0000
Message-ID: <135876.rc707066909@nixpkgs.nixlore.dev>
In-Reply-To: <135876.rc706848517@nixpkgs.nixlore.dev>
References: <135876@nixpkgs.nixlore.dev> <135876.rc706848517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135876#discussion_r707066909
X-GitHub-Login: ebbertd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7885,7 +7885,7 @@ with pkgs;
>  
>    ovito = libsForQt5.callPackage ../applications/graphics/ovito { };
>  
> -  owncloud-client = libsForQt514.callPackage ../applications/networking/owncloud-client { };
> +  owncloud-client = libsForQt515.callPackage ../applications/networking/owncloud-client { };

Thank you for your suggested change. I made the change.
