From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtrx: 7.1 -> 8.2.1 (resurrected)
Date: Sat, 08 Jan 2022 01:15:08 +0000
Message-ID: <153781.rc780607021@nixpkgs.nixlore.dev>
In-Reply-To: <153781.patch.ab001e250a4a@nixpkgs.nixlore.dev>
References: <153781@nixpkgs.nixlore.dev> <153781.patch.ab001e250a4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153781#discussion_r780607021
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/dtrx/default.nix b/pkgs/tools/compression/dtrx/default.nix
> @@ -0,0 +1,38 @@
> +{ lib, fetchFromGitHub, python3Packages
> +, gnutar, unzip, lhasa, rpm, binutils, cpio, gzip, p7zip, cabextract, unrar, unshield
> +, bzip2, xz, lzip
> +# unzip is handled by p7zip

This comment is not needed, is it?
