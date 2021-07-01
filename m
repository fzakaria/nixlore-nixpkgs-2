From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Enable cephfs-shell and use system liburing
Date: Thu, 01 Jul 2021 07:24:43 +0000
Message-ID: <128794.rc662044959@nixpkgs.nixlore.dev>
In-Reply-To: <128794.rc661838086@nixpkgs.nixlore.dev>
References: <128794@nixpkgs.nixlore.dev> <128794.rc661838086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128794#discussion_r662044959
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -67,6 +67,7 @@ let
>    optLibaio = shouldUsePkg libaio;
>    optLibxfs = shouldUsePkg libxfs;
>    optZfs = shouldUsePkg zfs;
> +  optUring = shouldUsePkg liburing;

Good point :+1: I was already getting annoyed from these ;)
