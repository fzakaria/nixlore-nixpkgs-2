From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: 2.0.1 -> 2.0.2
Date: Mon, 01 Feb 2021 19:29:35 +0000
Message-ID: <111599.rc568083697@nixpkgs.nixlore.dev>
In-Reply-To: <111599.patch.132da37b903f@nixpkgs.nixlore.dev>
References: <111599@nixpkgs.nixlore.dev> <111599.patch.132da37b903f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111599#discussion_r568083697
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -21,12 +21,6 @@ let
>    buildKernel = any (n: n == configFile) [ "kernel" "all" ];
>    buildUser = any (n: n == configFile) [ "user" "all" ];
>  
> -  # remove this patch at the next ZFS release (> 2.0.1)
> -  reapplyPathSanitizerPatch = fetchpatch {

Please remove fetchpatch from inputs.
