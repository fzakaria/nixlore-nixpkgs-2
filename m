From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce that package argument defaults are applied, cleans up optional dependency convention
Date: Wed, 28 Jul 2021 10:56:53 +0000
Message-ID: <131271.rc678194274@nixpkgs.nixlore.dev>
In-Reply-To: <131271.rc678056220@nixpkgs.nixlore.dev>
References: <131271@nixpkgs.nixlore.dev> <131271.rc678056220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131271#discussion_r678194274
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/duperemove/default.nix b/pkgs/tools/filesystems/duperemove/default.nix
> @@ -1,5 +1,5 @@
>  { lib, stdenv, fetchFromGitHub, libgcrypt
> -, pkg-config, glib, linuxHeaders ? stdenv.cc.libc.linuxHeaders, sqlite }:
> +, pkg-config, glib, linuxHeaders, sqlite }:

The default value was never used, so nothing has changed.
