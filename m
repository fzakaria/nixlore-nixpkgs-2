From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (linux_testing_)bcachefs(-tools): 5.9.0-2020.11.20 -> 5.13-2021-07-08
Date: Mon, 05 Jul 2021 15:31:13 +0000
Message-ID: <123765.rc664012689@nixpkgs.nixlore.dev>
In-Reply-To: <123765.patch.12cee96e74b0@nixpkgs.nixlore.dev>
References: <123765@nixpkgs.nixlore.dev> <123765.patch.12cee96e74b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123765#discussion_r664012689
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/bcachefs-tools/default.nix b/pkgs/tools/filesystems/bcachefs-tools/default.nix
> @@ -5,14 +5,14 @@
>  assert fuseSupport -> fuse3 != null;
>  
>  stdenv.mkDerivation {
> -  pname = "bcachefs-tools";
> -  version = "2020-11-17";
> +  pname = "bcachefs-tools-unstable";
> +  version = "2021-06-23";

```suggestion
  pname = "bcachefs-tools";
  version = "unstable-2021-06-23";
```
