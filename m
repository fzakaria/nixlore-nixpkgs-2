From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtree: 3.1.0 -> 3.1.1
Date: Sun, 02 Jul 2023 16:27:43 +0000
Message-ID: <241100.rc1249611640@nixpkgs.nixlore.dev>
In-Reply-To: <241100.patch.aec3288ba14e@nixpkgs.nixlore.dev>
References: <241100@nixpkgs.nixlore.dev> <241100.patch.aec3288ba14e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241100#discussion_r1249611640
X-GitHub-Login: prusnak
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

I don't like this change very much, please revert to `rec`
