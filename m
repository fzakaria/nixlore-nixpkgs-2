From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] brltty: 6.1 -> 6.3; nixos/brltty: use upstream units
Date: Mon, 01 Mar 2021 17:10:22 +0000
Message-ID: <114745.rc584895332@nixpkgs.nixlore.dev>
In-Reply-To: <114745.rc584738941@nixpkgs.nixlore.dev>
References: <114745@nixpkgs.nixlore.dev> <114745.rc584738941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114745#discussion_r584895332
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/brltty/default.nix b/pkgs/tools/misc/brltty/default.nix
> @@ -1,19 +1,21 @@
>  { lib, stdenv, fetchurl, pkg-config, python3, bluez
> +, tcl, acl, kmod, coreutils, shadow
>  , alsaSupport ? stdenv.isLinux, alsaLib ? null
>  , systemdSupport ? stdenv.isLinux, systemd ? null }:

Removed.
