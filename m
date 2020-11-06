From: "lightdiscord" <lightdiscord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.2.3-1 -> 1.5.0
Date: Fri, 06 Nov 2020 22:50:33 +0000
Message-ID: <103037.rc519043903@nixpkgs.nixlore.dev>
In-Reply-To: <103037.rc519024066@nixpkgs.nixlore.dev>
References: <103037@nixpkgs.nixlore.dev> <103037.rc519024066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103037#discussion_r519043903
X-GitHub-Login: lightdiscord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
> @@ -1,73 +1,43 @@
> [...]
>  
> -  sourceRoot = ".";
> +  vendorSha256 = "sha256-goaMQ4wmUoc/TLsIxmwH9C2VtKsnuwRmAs9C1sGosk0=";
>  
> -  unpackCmd = ''
> -    ar p "$src" data.tar.xz | tar xJ
> -  '';
> +  nativeBuildInputs = [ pkgconfig ];

In [all-packages.nix](https://raw.githubusercontent.com/NixOS/nixpkgs/master/pkgs/top-level/all-packages.nix) `pkgconfig` is an alias of `pkg-config` is there a reason to change ?
