From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kbd: split vlock into its own output
Date: Mon, 05 Jun 2023 16:06:59 +0000
Message-ID: <235568.rc1218290831@nixpkgs.nixlore.dev>
In-Reply-To: <235568.patch.bc83f8214c70@nixpkgs.nixlore.dev>
References: <235568@nixpkgs.nixlore.dev> <235568.patch.bc83f8214c70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235568#discussion_r1218290831
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kbd/default.nix b/pkgs/os-specific/linux/kbd/default.nix
> @@ -55,6 +55,12 @@ stdenv.mkDerivation rec {
>          --replace 'bzip2 ' '${bzip2.bin}/bin/bzip2 ' \
>          --replace 'xz '    '${xz.bin}/bin/xz ' \
>          --replace 'zstd '  '${zstd.bin}/bin/zstd '
> +

It might also be nice to add a comment indicating why this was split into its own output (while present in the commit message, that's not nearly as discoverable as a comment right above where this is happening).
