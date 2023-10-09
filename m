From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: remove unused dependencies
Date: Mon, 09 Oct 2023 22:55:47 +0000
Message-ID: <260092.rc1350936416@nixpkgs.nixlore.dev>
In-Reply-To: <260092.patch.cfed17c53978@nixpkgs.nixlore.dev>
References: <260092@nixpkgs.nixlore.dev> <260092.patch.cfed17c53978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260092#discussion_r1350936416
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/default.nix b/pkgs/os-specific/linux/firmware/fwupd/default.nix
> @@ -194,16 +192,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      fwupd-efi
>      protobufc
>      modemmanager
>      libmbim
>      libcbor
>      libqmi
>      xz # for liblzma
> -  ] ++ lib.optionals haveDell [

is haveDell used elsewhere?
