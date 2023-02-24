From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: init 2.7.1; migrate to cudaPackages
Date: Fri, 24 Feb 2023 19:05:22 +0000
Message-ID: <217410.rc1117503413@nixpkgs.nixlore.dev>
In-Reply-To: <217410.patch.434c3ea46cf5@nixpkgs.nixlore.dev>
References: <217410@nixpkgs.nixlore.dev> <217410.patch.434c3ea46cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217410#discussion_r1117503413
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -36653,18 +36653,18 @@ with pkgs;
> [...]
> +    cudaSupport = true;
> +    rocmSupport = false;
>    };
>  
> -  magma-hip = magma.override {
> -    useCUDA = false;
> -    useROCM = true;
> +  magma-hip = magma_2_6_2.override {

```suggestion
  magma-hip = magma.override {
```
why not just use magma here?
