From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Sat, 13 Nov 2021 05:59:08 +0000
Message-ID: <144779.rc748686722@nixpkgs.nixlore.dev>
In-Reply-To: <144779.rc748619160@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev> <144779.rc748619160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#discussion_r748686722
X-GitHub-Login: Princemachiavelli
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

Strange, not sure why it would build on my machine if the hash is wrong (perhaps if it's pre-fetched it bypasses some check?). I've updated the hash.
