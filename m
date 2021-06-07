From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Plasma Mobile Gear 21.05
Date: Mon, 07 Jun 2021 09:39:04 +0000
Message-ID: <125156.rc646428727@nixpkgs.nixlore.dev>
In-Reply-To: <125156@nixpkgs.nixlore.dev>
References: <125156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125156#discussion_r646428727
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5997,6 +6001,8 @@ in
>  
>    kalibrate-hackrf = callPackage ../applications/radio/kalibrate-hackrf { };
>  
> +  kalk = libsForQt5.callPackage ../applications/science/math/kalk { };

should be below kakoune.
