From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/linux: document some tips in debugging stdenv bootstrap tower
Date: Mon, 02 Jan 2023 07:45:51 +0000
Message-ID: <208478.rc1059871322@nixpkgs.nixlore.dev>
In-Reply-To: <208478.patch.062e14b5617f@nixpkgs.nixlore.dev>
References: <208478@nixpkgs.nixlore.dev> <208478.patch.062e14b5617f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208478#discussion_r1059871322
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -1,8 +1,55 @@
>  # This file constructs the standard build environment for the
> -# Linux/i686 platform.  It's completely pure; that is, it relies on no
> +# Linux platform.  It's completely pure; that is, it relies on no
>  # external (non-Nix) tools, such as /usr/bin/gcc, and it contains a C
>  # compiler and linker that do not search in default locations,
>  # ensuring purity of components produced by it.
> +#
> +# It starts from prebuilt seed bootstrapFiles and creates series of

```suggestion
# It starts from prebuilt seed bootstrapFiles and creates a series of
```
