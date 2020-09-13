From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] busybox: Fix 404 error by using git instead
Date: Sun, 13 Sep 2020 10:01:27 +0000
Message-ID: <97894.rc487508676@nixpkgs.nixlore.dev>
In-Reply-To: <97894.patch.a9597f957371@nixpkgs.nixlore.dev>
References: <97894@nixpkgs.nixlore.dev> <97894.patch.a9597f957371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97894#discussion_r487508676
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, lib, buildPackages, fetchurl, fetchzip
> +{ stdenv, lib, buildPackages, fetchurl, fetchgit

```suggestion
{ stdenv, lib, buildPackages, fetchurl, fetchFromGitLab
```

see the other suggested change
