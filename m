From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtree: 3.1.0 -> 3.1.1
Date: Thu, 06 Jul 2023 10:30:12 +0000
Message-ID: <241100.rc1254249091@nixpkgs.nixlore.dev>
In-Reply-To: <241100.rc1249611640@nixpkgs.nixlore.dev>
References: <241100@nixpkgs.nixlore.dev> <241100.rc1249611640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241100#discussion_r1254249091
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/libtree/default.nix b/pkgs/development/tools/misc/libtree/default.nix
> @@ -1,36 +1,42 @@
> [...]
> +, libtree
> +, runCommand
> +, coreutils
> +, dieHook
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

You're welcome, feel free to let me know if you need anything else.
