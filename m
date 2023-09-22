From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curlftpfs: apply SUSE patches
Date: Fri, 22 Sep 2023 10:37:11 +0000
Message-ID: <256554.rc1334205407@nixpkgs.nixlore.dev>
In-Reply-To: <256554.patch.f1dceb091995@nixpkgs.nixlore.dev>
References: <256554@nixpkgs.nixlore.dev> <256554.patch.f1dceb091995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256554#discussion_r1334205407
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/curlftpfs/default.nix b/pkgs/tools/filesystems/curlftpfs/default.nix
> @@ -14,6 +14,8 @@ stdenv.mkDerivation rec {
>      # it is known to cause problems. Search online for "rpl_malloc" and
>      # "rpl_realloc" to find out more.
>      ./fix-rpl_malloc.patch
> +    ./suse-bug-580609.patch
> +    # ./suse-bug-955687.patch

Just remove the line and the file if the patch is unneeded.
