From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename "withX" option to "x11Support"
Date: Thu, 16 Jun 2022 13:24:02 +0000
Message-ID: <177832.rc899079040@nixpkgs.nixlore.dev>
In-Reply-To: <177832.patch.fd16dc674309@nixpkgs.nixlore.dev>
References: <177832@nixpkgs.nixlore.dev> <177832.patch.fd16dc674309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177832#discussion_r899079040
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -15,7 +15,7 @@
>  , libgccjit, targetPlatform, makeWrapper # native-comp params
>  , fetchFromSavannah
>  , systemd ? null
> -, withX ? !stdenv.isDarwin
> +, x11Support ? !stdenv.isDarwin

This makes the x11 option inconsistent with all other options in the derivation.
I don't really like it.
