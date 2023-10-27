From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] checksec: Fix deps
Date: Fri, 27 Oct 2023 09:25:20 +0000
Message-ID: <239085.rc1374309652@nixpkgs.nixlore.dev>
In-Reply-To: <239085.patch.031e6935f9c9@nixpkgs.nixlore.dev>
References: <239085@nixpkgs.nixlore.dev> <239085.patch.031e6935f9c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239085#discussion_r1374309652
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/checksec/default.nix b/pkgs/os-specific/linux/checksec/default.nix
> @@ -24,6 +30,7 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./0001-attempt-to-modprobe-config-before-checking-kernel.patch
> +    ./0001-Drop-env-purging.patch

```suggestion
    ./0002-drop-env-purging.patch
```

There is already a 0001 patch.
