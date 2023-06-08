From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-bin: only include Linux-specific dependencies when building on Linux
Date: Thu, 08 Jun 2023 16:05:46 +0000
Message-ID: <236535.rc1223265161@nixpkgs.nixlore.dev>
In-Reply-To: <236535.patch.2312d0f9f03a@nixpkgs.nixlore.dev>
References: <236535@nixpkgs.nixlore.dev> <236535.patch.2312d0f9f03a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236535#discussion_r1223265161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torch/bin.nix b/pkgs/development/python-modules/torch/bin.nix
> @@ -40,18 +40,19 @@ in buildPythonPackage {
>  
>    nativeBuildInputs = [
>      addOpenGLRunpath
> +    patchelf

patchelf is already included in stdenv
