From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-media-driver: 22.5.0 -> 22.5.2
Date: Mon, 22 Aug 2022 12:39:50 +0000
Message-ID: <187796.rc951389731@nixpkgs.nixlore.dev>
In-Reply-To: <187796.patch.196812302f77@nixpkgs.nixlore.dev>
References: <187796@nixpkgs.nixlore.dev> <187796.patch.196812302f77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187796#discussion_r951389731
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/intel-media-driver/default.nix b/pkgs/development/libraries/intel-media-driver/default.nix
> @@ -58,6 +60,10 @@ stdenv.mkDerivation rec {
>        $out/lib/dri/iHD_drv_video.so
>    '';
>  
> +  passhtru.tests = {
> +    inherit (pkgsi686Linux) intel-media-driver;

I'm guessing this is what's upsetting ofborg
