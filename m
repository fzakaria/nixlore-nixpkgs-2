From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] synology-drive: init at 3.0.1-12674
Date: Sun, 17 Oct 2021 12:54:48 +0000
Message-ID: <141977.rc730411155@nixpkgs.nixlore.dev>
In-Reply-To: <141977.patch.fbe969c6c246@nixpkgs.nixlore.dev>
References: <141977@nixpkgs.nixlore.dev> <141977.patch.fbe969c6c246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141977#discussion_r730411155
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/synology-drive/default.nix b/pkgs/applications/networking/synology-drive/default.nix
> @@ -0,0 +1,44 @@
> +{ autoPatchelfHook, dpkg, fetchurl, glibc, lib, gnome, qt5, stdenv, }:

> Arguments should be listed in the order they are used, with the exception of lib, which always goes first.

See: https://nixos.org/manual/nixpkgs/unstable/#sec-syntax
