From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gegl: fix reproducibility issue
Date: Sun, 07 May 2023 09:33:14 +0000
Message-ID: <230429.rc1186817489@nixpkgs.nixlore.dev>
In-Reply-To: <230429.patch.9b726e9ceedd@nixpkgs.nixlore.dev>
References: <230429@nixpkgs.nixlore.dev> <230429.patch.9b726e9ceedd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230429#discussion_r1186817489
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gegl/default.nix b/pkgs/development/libraries/gegl/default.nix
> @@ -47,6 +47,10 @@ stdenv.mkDerivation rec {
>      sha256 = "CkzbQWNeQGoISc0NPwPK99l8q4qhPShwfVMtAInVYSY=";
>    };
>  
> +  patches = [
> +    ./reproducibility_fix.patch

Please add a comment what this does (e.g. `` Fixes `default-value` for `GeglConfig::threads` and `GeglConfig::tile-cache-size` properties in `Gegl-0.4.gir` ``) and a link to upstream merge request.
