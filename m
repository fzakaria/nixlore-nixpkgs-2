From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fuse-archive: init at 0.1.14
Date: Sun, 09 Jul 2023 01:07:41 +0000
Message-ID: <242304.rc1257393246@nixpkgs.nixlore.dev>
In-Reply-To: <242304.patch.2f456dc31c0b@nixpkgs.nixlore.dev>
References: <242304@nixpkgs.nixlore.dev> <242304.patch.2f456dc31c0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242304#discussion_r1257393246
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/fuse-archive/default.nix b/pkgs/tools/filesystems/fuse-archive/default.nix
> @@ -0,0 +1,47 @@
> +{ lib
> +, fetchFromGitHub
> +, pkg-config
> +, stdenv
> +, fuse
> +, libarchive
> +}:

```suggestion
{ lib
, stdenv
, fetchFromGitHub
, fuse
, libarchive
, pkg-config
}:
```

This is a bit of style. The order of parameters in the input list is: lib, stdenv,  fetchers, and all the rest in asciibetical  order.
