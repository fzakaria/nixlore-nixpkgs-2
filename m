From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] xen: add 4.15 version
Date: Sun, 14 Nov 2021 17:05:31 +0000
Message-ID: <121513.rc748881839@nixpkgs.nixlore.dev>
In-Reply-To: <121513.patch.2f40c4647b1b@nixpkgs.nixlore.dev>
References: <121513@nixpkgs.nixlore.dev> <121513.patch.2f40c4647b1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121513#discussion_r748881839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic.nix b/pkgs/applications/virtualization/xen/generic.nix
> @@ -4,20 +4,18 @@ config:
>  # Xen
>  , bison, bzip2, checkpolicy, dev86, figlet, flex, gettext, glib
>  , acpica-tools, libaio, libiconv, libuuid, ncurses, openssl, perl
> -, python2Packages
> -# python2Packages.python
>  , xz, yajl, zlib
> +, pythonPackages

Please use python3Packages.
