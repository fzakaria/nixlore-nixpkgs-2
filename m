From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/tools: pkgconfig -> pkg-config (2)
Date: Sun, 17 Jan 2021 10:34:12 +0000
Message-ID: <109613.rc559141754@nixpkgs.nixlore.dev>
In-Reply-To: <109613.patch.d6aeae8f90a4@nixpkgs.nixlore.dev>
References: <109613@nixpkgs.nixlore.dev> <109613.patch.d6aeae8f90a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109613#discussion_r559141754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/ted/default.nix b/pkgs/tools/typesetting/ted/default.nix
> @@ -10,11 +10,11 @@ stdenv.mkDerivation rec {
>    };
>  
>    preConfigure = ''
> -    mkdir pkgconfig-append
> -    pushd pkgconfig-append
> +    mkdir pkg-config-append

Same here.
