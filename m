From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proot: 20190510 -> 5.2.0
Date: Thu, 07 Oct 2021 20:33:32 +0000
Message-ID: <140197.rc724512530@nixpkgs.nixlore.dev>
In-Reply-To: <140197.patch.1f14a74ec248@nixpkgs.nixlore.dev>
References: <140197@nixpkgs.nixlore.dev> <140197.patch.1f14a74ec248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140197#discussion_r724512530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/proot/default.nix b/pkgs/tools/system/proot/default.nix
> @@ -1,15 +1,20 @@
> [...]
> -stdenv.mkDerivation {
> +{ lib, stdenv, fetchFromGitHub, fetchpatch
> +, talloc
> +, pkg-config
> +, libarchive
> +, git
> +, ncurses
> +, docutils, swig, python3, coreutils, enablePython ? true }:

```suggestion
, docutils, swig, python3, coreutils, enablePython ? true
}:
```
