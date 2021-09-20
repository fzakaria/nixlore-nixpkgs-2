From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] proj: 7.2.1 -> 8.1.1
Date: Mon, 20 Sep 2021 09:14:00 +0000
Message-ID: <138479.rc711997822@nixpkgs.nixlore.dev>
In-Reply-To: <138479.patch.71666e18f1af@nixpkgs.nixlore.dev>
References: <138479@nixpkgs.nixlore.dev> <138479.patch.71666e18f1af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138479#discussion_r711997822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
> @@ -12,23 +12,15 @@
> [...]
>      repo = "PROJ";
>      rev = version;
> -    sha256 = "0mymvfvs8xggl4axvlj7kc1ksd9g94kaz6w1vdv0x2y5mqk93gx9";
> +    sha256 = "sha256-Z2nruyowC3NG4Wb8AFBL0PME/zp9D7SwQdMSl6VjH/w=";
>    };
>  
> -  patches = [
> -    (fetchpatch { # https://github.com/OSGeo/PROJ/issues/2557

Please remove the unused fetchpatch from inputs.
