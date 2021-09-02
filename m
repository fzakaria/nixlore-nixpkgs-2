From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NTFS-3G and PROGS security fixes update
Date: Thu, 02 Sep 2021 11:20:59 +0000
Message-ID: <136457.rc700989239@nixpkgs.nixlore.dev>
In-Reply-To: <136457.patch.7ca49a701a7b@nixpkgs.nixlore.dev>
References: <136457@nixpkgs.nixlore.dev> <136457.patch.7ca49a701a7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136457#discussion_r700989239
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ntfs-3g/default.nix b/pkgs/tools/filesystems/ntfs-3g/default.nix
> @@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
>      '';
>  
>    meta = with lib; {
> -    homepage = "https://www.tuxera.com/community/open-source-ntfs-3g/";
> +    homepage = "https://github.com/tuxera/ntfs-3g";

maybe point to the Wiki here: https://github.com/tuxera/ntfs-3g/wiki
