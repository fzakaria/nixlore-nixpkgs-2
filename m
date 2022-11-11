From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gdal: 3.4.2 -> 3.5.2
Date: Fri, 11 Nov 2022 00:11:25 +0000
Message-ID: <179406.rc1019720592@nixpkgs.nixlore.dev>
In-Reply-To: <179406.patch.80703c4155cf@nixpkgs.nixlore.dev>
References: <179406@nixpkgs.nixlore.dev> <179406.patch.80703c4155cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179406#discussion_r1019720592
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -1,84 +1,154 @@
> [...]
> +, hdf4
> +, hdf5-cpp
> +, libiconv
> +, libjpeg
> +, json_c
> +, libjxl
> +, libhwy
> +, kea

This is a DHCP server, this makes no sense at all. You're probably looking for http://www.kealib.org/.
