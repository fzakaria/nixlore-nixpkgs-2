From: "earldouglas" <earldouglas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] archi: 4.7.1 -> 5.0.2
Date: Sun, 20 Aug 2023 21:35:02 +0000
Message-ID: <228775.rc1299438157@nixpkgs.nixlore.dev>
In-Reply-To: <228775.patch.ecebde75a479@nixpkgs.nixlore.dev>
References: <228775@nixpkgs.nixlore.dev> <228775.patch.ecebde75a479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228775#discussion_r1299438157
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/archi/default.nix b/pkgs/tools/misc/archi/default.nix
> @@ -11,13 +11,13 @@
> [...]
> +  version = "5.0.2";
>  
>    src =
>      if stdenv.hostPlatform.system == "x86_64-linux" then
>        fetchurl {
> -        url = "https://www.archimatetool.com/downloads/archi/Archi-Linux64-${version}.tgz";
> -        sha256 = "0sd57cfnh5q2p17sd86c8wgmqyipg29rz6iaa5brq8mwn8ps2fdw";
> +        url = "https://www.archimatetool.com/downloads/archi.php?/5.0.2/Archi-Linux64-${version}.tgz";

Could `5.0.2` be replaced by `${version}` in the URL here?
