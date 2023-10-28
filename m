From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: add darwin pkgs
Date: Sat, 28 Oct 2023 21:54:26 +0000
Message-ID: <248090.rc1375326404@nixpkgs.nixlore.dev>
In-Reply-To: <248090.patch.c1fab0606692@nixpkgs.nixlore.dev>
References: <248090@nixpkgs.nixlore.dev> <248090.patch.c1fab0606692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248090#discussion_r1375326404
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/linux.nix b/pkgs/applications/misc/logseq/linux.nix
> @@ -0,0 +1,67 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, appimageTools
> +, makeWrapper
> +  # graphs will not sync without matching upstream's major electron version
> +, electron_24

Electron version 24.8.6 is EOL
