From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jool: add service for setting up SIIT/NAT64
Date: Sun, 02 Jul 2023 00:42:55 +0000
Message-ID: <240982.rc1249044126@nixpkgs.nixlore.dev>
In-Reply-To: <240982.patch.e5319b3512dc@nixpkgs.nixlore.dev>
References: <240982@nixpkgs.nixlore.dev> <240982.patch.e5319b3512dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240982#discussion_r1249044126
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/jool/cli.nix b/pkgs/os-specific/linux/jool/cli.nix
> @@ -10,6 +12,10 @@ stdenv.mkDerivation {
>  
>    src = sourceAttrs.src;
>  
> +  patches = [
> +    ./validate-config.patch

What is the source of this patch? Did you write this yourself? do we want to upstream this=
