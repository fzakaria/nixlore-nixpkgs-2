From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: make it use SUID wrapped version of unix_ckpwd
Date: Thu, 27 Jan 2022 16:09:47 +0000
Message-ID: <156974.rc793767355@nixpkgs.nixlore.dev>
In-Reply-To: <156974.patch.ffdadd3ef916@nixpkgs.nixlore.dev>
References: <156974@nixpkgs.nixlore.dev> <156974.patch.ffdadd3ef916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156974#discussion_r793767355
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/pam/default.nix b/pkgs/os-specific/linux/pam/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, buildPackages, fetchurl, flex, cracklib, db4, gettext, audit
> +{ lib, stdenv, buildPackages, fetchurl, pkg-config, flex, cracklib, db4, gettext, audit

This new `pkg-config` argument appears unused / stray, remove?
