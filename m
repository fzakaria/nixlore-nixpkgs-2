From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dar: cleanup
Date: Tue, 22 Nov 2022 07:10:37 +0000
Message-ID: <202310.rc1028945204@nixpkgs.nixlore.dev>
In-Reply-To: <202310.patch.6061e43de34e@nixpkgs.nixlore.dev>
References: <202310@nixpkgs.nixlore.dev> <202310.patch.6061e43de34e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202310#discussion_r1028945204
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/dar/default.nix b/pkgs/tools/backup/dar/default.nix
> @@ -1,41 +1,62 @@
> -{ lib, gccStdenv, fetchurl
> -, which
> -, attr, e2fsprogs
> -, curl, libargon2, librsync, libthreadar
> -, gpgme, libgcrypt, openssl
> -, bzip2, lz4, lzo, xz, zlib
> -, CoreFoundation

Can we keep their current sort order? Right now they are sorted into groups - libraries, encryption, compression.
