From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] libxml2: fix CVE-2020-24977
Date: Thu, 26 Nov 2020 22:30:49 +0000
Message-ID: <105088.rc531242171@nixpkgs.nixlore.dev>
In-Reply-To: <105088.patch.84d79a90b1fb@nixpkgs.nixlore.dev>
References: <105088@nixpkgs.nixlore.dev> <105088.patch.84d79a90b1fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105088#discussion_r531242171
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
> @@ -27,15 +27,20 @@ stdenv.mkDerivation rec {
>      #   https://github.com/NixOS/nixpkgs/pull/63174
>      #   https://github.com/NixOS/nixpkgs/pull/72342
>      ./utf8-xmlErrorFuncHandler.patch
> +    (fetchpatch {
> +      name = "CVE-2019-20388.patch";
> +      url = "https://gitlab.gnome.org/GNOME/libxml2/commit/6088a74bcf7d0c42e24cff4594d804e1d3c9fbca.patch";
> +      sha256 = "070s7al2r2k92320h9cdfc2097jy4kk04d0disc98ddc165r80jl";
> +    })

drive-by patch sorting
