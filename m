From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checksec: Fix deps
Date: Fri, 27 Oct 2023 18:51:19 +0000
Message-ID: <239085.rc1374941769@nixpkgs.nixlore.dev>
In-Reply-To: <239085.rc1374309652@nixpkgs.nixlore.dev>
References: <239085@nixpkgs.nixlore.dev> <239085.rc1374309652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239085#discussion_r1374941769
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/checksec/default.nix b/pkgs/os-specific/linux/checksec/default.nix
> @@ -24,6 +30,7 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./0001-attempt-to-modprobe-config-before-checking-kernel.patch
> +    ./0001-Drop-env-purging.patch

And please add a comment explaining its purpose
