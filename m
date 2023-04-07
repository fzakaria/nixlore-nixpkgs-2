From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fuse-7z-ng: add patch to zero-init `struct fuse_operations`
Date: Fri, 07 Apr 2023 19:17:02 +0000
Message-ID: <225180.rc1160911066@nixpkgs.nixlore.dev>
In-Reply-To: <225180.patch.e9cb831ee1bd@nixpkgs.nixlore.dev>
References: <225180@nixpkgs.nixlore.dev> <225180.patch.e9cb831ee1bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225180#discussion_r1160911066
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/fuse-7z-ng/zero-init-fuse-operations.patch b/pkgs/tools/filesystems/fuse-7z-ng/zero-init-fuse-operations.patch
> @@ -0,0 +1,12 @@
> +Zero-initialize unset fields of `struct fuse_operations`.

And add a link to https://github.com/kedazo/fuse-7z-ng/pull/8 here as well.
