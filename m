From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Plasma Mobile Gear 21.05
Date: Mon, 07 Jun 2021 09:40:46 +0000
Message-ID: <125156.rc646430026@nixpkgs.nixlore.dev>
In-Reply-To: <125156@nixpkgs.nixlore.dev>
References: <125156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125156#discussion_r646430026
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24627,6 +24641,8 @@ in
>  
>    kile = libsForQt5.callPackage ../applications/editors/kile { };
>  
> +  kirigami-addons = libsForQt5.callPackage ../development/libraries/kirigami-addons { };

Shouldn't this be in `pkgs/top-level/qt5-packages.nix`?
