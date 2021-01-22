From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1: use newScope to create package set
Date: Fri, 22 Jan 2021 13:46:48 +0000
Message-ID: <110459.rc562640771@nixpkgs.nixlore.dev>
In-Reply-To: <110459.rc562605501@nixpkgs.nixlore.dev>
References: <110459@nixpkgs.nixlore.dev> <110459.rc562605501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110459#discussion_r562640771
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2534,9 +2534,7 @@ in
>  
>    monetdb = callPackage ../servers/sql/monetdb { };
>  
> -  monado = callPackage ../applications/graphics/monado {
> -    inherit (gst_all_1) gstreamer gst-plugins-base;
> -  };
> +  monado = gst_all_1.callPackage ../applications/graphics/monado {  };

Related RFC https://github.com/NixOS/rfcs/pull/83.
