From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pict-rs: 0.3.0-alpha.37 -> 0.3.3
Date: Tue, 09 May 2023 10:18:40 +0000
Message-ID: <230778.rc1188443416@nixpkgs.nixlore.dev>
In-Reply-To: <230778.rc1188046223@nixpkgs.nixlore.dev>
References: <230778@nixpkgs.nixlore.dev> <230778.rc1188046223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230778#discussion_r1188443416
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/pict-rs/default.nix b/pkgs/servers/web-apps/pict-rs/default.nix
> @@ -13,17 +13,22 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-21yfsCicn2bjSNEMMWDG8wvnw10uT3M1L3cXCUhc24c=";
> +    sha256 = "mEZBFDR+/aMRFw54Yq+f1gyEz8H+5IggNCpzv3UdDFg=";
>    };
>  
> -  cargoSha256 = "sha256-F/mqdIjF5QOq5Plnq0DyeFP1+b7dCBcoU9iFxzcaZws=";
> +  cargoLock = {

Cargolock needs to be used when there is a git dependency. Usually when you dont use it, nix complains and tells you to use it. If youve followed nix instructions, its most likely right.
