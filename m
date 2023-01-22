From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: enable extra features
Date: Sun, 22 Jan 2023 20:47:44 +0000
Message-ID: <212134.rc1083541465@nixpkgs.nixlore.dev>
In-Reply-To: <212134.patch.feaf1a72bc08@nixpkgs.nixlore.dev>
References: <212134@nixpkgs.nixlore.dev> <212134.patch.feaf1a72bc08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212134#discussion_r1083541465
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
> @@ -1,6 +1,9 @@
> -{ lib, fetchFromGitHub, stdenv, autoreconfHook
> +{ lib, fetchFromGitHub, stdenv, autoreconfHook, pkg-config
>  , ncurses
>  , IOKit
> +, libcap
> +, libnl
> +, openvzSupport ? stdenv.isLinux

```suggestion
, openvzSupport ? false
```
