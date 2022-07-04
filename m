From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcftools: patch CVE-2019-5086 and CVE-2019-5087
Date: Mon, 04 Jul 2022 17:18:38 +0000
Message-ID: <179192.rc913159854@nixpkgs.nixlore.dev>
In-Reply-To: <179192.rc912491999@nixpkgs.nixlore.dev>
References: <179192@nixpkgs.nixlore.dev> <179192.rc912491999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179192#discussion_r913159854
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/xcftools/default.nix b/pkgs/tools/graphics/xcftools/default.nix
> @@ -11,7 +11,14 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ libpng perl gettext ];
>  
> -  patchPhase = ''
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/gladk/xcftools/commit/59c38e3e45b9112c2bcb4392bccf56e297854f8a.patch";

done
