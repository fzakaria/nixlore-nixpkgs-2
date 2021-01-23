From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmer: Add cargo hashes for Python 3.6/3.7/3.9 support
Date: Sat, 23 Jan 2021 22:19:05 +0000
Message-ID: <109039.rc563206386@nixpkgs.nixlore.dev>
In-Reply-To: <109039.rc556300352@nixpkgs.nixlore.dev>
References: <109039@nixpkgs.nixlore.dev> <109039.rc556300352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109039#discussion_r563206386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wasmer/default.nix b/pkgs/development/python-modules/wasmer/default.nix
> @@ -20,7 +20,12 @@ let
>        sha256 = "0302lcfjlw7nz18nf86z6swhhpp1qnpwcsm2fj4avl22rsv0h78j";
>      };
>  
> -    cargoSha256 = "0d83dniijjq8rc4fcwj6ja5x4hxh187afnqfd8c9fzb8nx909a0v";
> +    cargoSha256 = {

Going to close this in favor of daniels PR.
