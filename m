From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NTFS-3G and PROGS security fixes update
Date: Thu, 02 Sep 2021 12:50:30 +0000
Message-ID: <136457.rc701050417@nixpkgs.nixlore.dev>
In-Reply-To: <136457.rc700989723@nixpkgs.nixlore.dev>
References: <136457@nixpkgs.nixlore.dev> <136457.rc700989723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136457#discussion_r701050417
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ntfs-3g/default.nix b/pkgs/tools/filesystems/ntfs-3g/default.nix
> @@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
>  
>    src = fetchurl {
>      url = "https://tuxera.com/opensource/ntfs-3g_ntfsprogs-${version}.tgz";

You can give [`autoreconfHook`](https://nixos.wiki/wiki/Packaging/Quirks_and_Caveats) a try. Otherwise, let's postpone this change.
