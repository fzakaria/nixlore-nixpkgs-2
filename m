From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapbox-gl-native: use upstream version plus patch
Date: Sun, 21 Mar 2021 00:53:56 +0000
Message-ID: <117052.rc598201475@nixpkgs.nixlore.dev>
In-Reply-To: <117052.rc598170523@nixpkgs.nixlore.dev>
References: <117052@nixpkgs.nixlore.dev> <117052.rc598170523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117052#discussion_r598201475
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mapbox-gl-native/default.nix b/pkgs/development/libraries/mapbox-gl-native/default.nix
> @@ -1,20 +1,38 @@
> [...]
> +    rev = "maps-v${version}";
> +    sha256 = "027rw23yvd5a6nl9b5hsanddc44nyb17l2whdcq9fxb9n6vcda4c";
>      fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "add-support-for-using-qmapboxgl-as-proper-cmake-dependency.patch";

Oops, I took the wrong commit. I'll fix it later.
