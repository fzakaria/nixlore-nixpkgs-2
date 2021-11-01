From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuzzel: 1.6.1 -> 1.6.4
Date: Mon, 01 Nov 2021 01:27:27 +0000
Message-ID: <141836.rc739909424@nixpkgs.nixlore.dev>
In-Reply-To: <141836.rc735534326@nixpkgs.nixlore.dev>
References: <141836@nixpkgs.nixlore.dev> <141836.rc735534326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141836#discussion_r739909424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fuzzel/default.nix b/pkgs/applications/misc/fuzzel/default.nix
> @@ -54,15 +49,15 @@ stdenv.mkDerivation rec {
> [...]
> +    ++ lib.optional (withSVGBackend == "librsvg") librsvg;
>  
>    mesonBuildType = "release";
>  
>    mesonFlags = [
> -    (mesonFeatureFlag "enable-cairo" enableCairo)
> -    (mesonFeatureFlag "enable-png" enablePNG)
> -    (mesonFeatureFlag "enable-svg" enableSVG)

You can leave it like it is right now, it is not that important to be honest. I was just wondering if there was a deeper reason to it and I agree that the function is very small.
