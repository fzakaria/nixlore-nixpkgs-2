From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] feat: add support for the RaspberryPi CM4
Date: Wed, 27 Apr 2022 02:02:38 +0000
Message-ID: <170528.rc859310591@nixpkgs.nixlore.dev>
In-Reply-To: <170528.rc859306513@nixpkgs.nixlore.dev>
References: <170528@nixpkgs.nixlore.dev> <170528.rc859306513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170528#discussion_r859310591
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/raspberrypi-wireless/default.nix b/pkgs/os-specific/linux/firmware/raspberrypi-wireless/default.nix
> @@ -32,20 +32,19 @@ stdenv.mkDerivation {
> [...]
> +
>      runHook postInstall
>    '';
>  
> -  outputHashMode = "recursive";
> -  outputHashAlgo = "sha256";
> -  outputHash = "sha256-Fw8EC1jzszWg9rNH01oaOIHnSYDuF6ov6ulmIAPuNz4=";
> -

Yeah, this doesn't really cause any big rebuilds AFAICT
