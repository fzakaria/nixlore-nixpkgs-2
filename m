From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] imagemagick: make 7.0 default
Date: Mon, 22 Feb 2021 17:36:10 +0000
Message-ID: <114007.rc580446310@nixpkgs.nixlore.dev>
In-Reply-To: <114007.patch.d3cd7c36c397@nixpkgs.nixlore.dev>
References: <114007@nixpkgs.nixlore.dev> <114007.patch.d3cd7c36c397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114007#discussion_r580446310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdmtx/default.nix b/pkgs/development/libraries/libdmtx/default.nix
> @@ -1,18 +1,27 @@
> [...]
>  
>    meta = {
>      description = "An open source software for reading and writing Data Matrix barcodes";
> -    homepage = "http://libdmtx.org";
> +    homepage = "https://github.com/dmtx/libdmtx";
> +    changelog = "https://github.com/dmtx/libdmtx/blob/v${version}/ChangeLog";
>      platforms = lib.platforms.all;
>      maintainers = [ ];

Maybe you can add yourself as a maintainer?
