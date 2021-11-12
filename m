From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Fri, 12 Nov 2021 22:24:37 +0000
Message-ID: <144779.rc748619160@nixpkgs.nixlore.dev>
In-Reply-To: <144779.patch.20e70662381b@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev> <144779.patch.20e70662381b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#discussion_r748619160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -48,7 +48,7 @@ assert raspiCameraSupport -> (stdenv.isLinux && stdenv.isAarch64);
>  
>  stdenv.mkDerivation rec {
>    pname = "gst-plugins-good";
> -  version = "1.18.4";
> +  version = "1.18.5";
>  
>    outputs = [ "out" "dev" ];

Hash did not get an update?
