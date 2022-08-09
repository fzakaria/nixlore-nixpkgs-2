From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] linux: disable NTFS_FS, enable NTFS3_LZX_XPRESS and NTFS3_FS_POSIX_ACL
Date: Tue, 09 Aug 2022 22:19:10 +0000
Message-ID: <185839.rc941849459@nixpkgs.nixlore.dev>
In-Reply-To: <185839.rc941848702@nixpkgs.nixlore.dev>
References: <185839@nixpkgs.nixlore.dev> <185839.rc941848702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185839#discussion_r941849459
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -394,6 +394,10 @@ let
>        EXT4_FS_SECURITY  = yes;
>        EXT4_ENCRYPTION   = option yes;
>  
> +      NTFS_FS = no;

It's already implied for `NTFS3_FS` to be a module (same for every other filesystem there).
