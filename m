From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Security fixes
Date: Mon, 25 Jul 2022 17:33:47 +0000
Message-ID: <182834.rc929134446@nixpkgs.nixlore.dev>
In-Reply-To: <182834.patch.272829bc547f@nixpkgs.nixlore.dev>
References: <182834@nixpkgs.nixlore.dev> <182834.patch.272829bc547f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182834#discussion_r929134446
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/2.0x.nix b/pkgs/tools/misc/grub/2.0x.nix
> @@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
>  
>      # Pull upstream patch to fix linkage against binutils-2.36.
>      (fetchpatch {
> -      name = "binutils-2.36";
> +      name = "binutils-2.36.patch";

:heavy_check_mark: (see the commit for details if you're reviewing and confused)
