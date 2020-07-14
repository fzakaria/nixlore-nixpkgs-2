From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] lvm: cleanups
Date: Tue, 14 Jul 2020 09:12:59 +0000
Message-ID: <93024.rc454217000@nixpkgs.nixlore.dev>
In-Reply-To: <93024.rc454215642@nixpkgs.nixlore.dev>
References: <93024@nixpkgs.nixlore.dev> <93024.rc454215642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93024#discussion_r454217000
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
> @@ -1,48 +1,71 @@
> [...]
> +, fetchurl
> +, pkgconfig
> +, utillinux
> +, libuuid
>  , thin-provisioning-tools, libaio
> -, enable_dmeventd ? false }:
> +, enable_cmdlib ? false
> +, enable_dmeventd ? false

okay, will update.
