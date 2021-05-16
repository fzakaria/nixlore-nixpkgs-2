From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] atop, netatop, nixos/atop: improve packaging and options
Date: Sun, 16 May 2021 23:06:29 +0000
Message-ID: <123053.rc633151651@nixpkgs.nixlore.dev>
In-Reply-To: <123053.patch.033cdffa9ba0@nixpkgs.nixlore.dev>
References: <123053@nixpkgs.nixlore.dev> <123053.patch.033cdffa9ba0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123053#discussion_r633151651
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/atop/default.nix b/pkgs/os-specific/linux/atop/default.nix
> @@ -1,4 +1,14 @@
> [...]
> +, stdenv
> +, fetchurl
> +, zlib
> +, ncurses
> +, findutils
> +, systemd
> +, python3
> +  # makes the package unfree via pynvml

```suggestion
# makes the package unfree via pynvml
```
