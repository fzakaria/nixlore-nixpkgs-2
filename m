From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniupnpd-nftables: init at 2.3.3
Date: Wed, 12 Jul 2023 10:47:15 +0000
Message-ID: <239028.rc1260987190@nixpkgs.nixlore.dev>
In-Reply-To: <239028.rc1260974117@nixpkgs.nixlore.dev>
References: <239028@nixpkgs.nixlore.dev> <239028.rc1260974117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239028#discussion_r1260987190
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/miniupnpd/default.nix b/pkgs/tools/networking/miniupnpd/default.nix
> @@ -15,22 +16,40 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs= [ pkg-config makeWrapper ];
>  
>  
>    # ./configure is not a standard configure file, errors with:
>    # Option not recognized : --prefix=
>    dontAddPrefix = true;
>  
> +  FW = firewall;

I use configureFlags now
