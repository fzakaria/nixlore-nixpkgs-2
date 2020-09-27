From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update Vulkan, SPIR-V, glslang and shaderc
Date: Sun, 27 Sep 2020 08:39:39 +0000
Message-ID: <94049.rc495547019@nixpkgs.nixlore.dev>
In-Reply-To: <94049.patch.00946dc283ad@nixpkgs.nixlore.dev>
References: <94049@nixpkgs.nixlore.dev> <94049.patch.00946dc283ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94049#discussion_r495547019
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15824,24 +15824,24 @@ in
> [...]
>            repo = "SPIRV-Tools";
> -          rev = "323a81fc5e30e43a04e5e22af4cba98ca2a161e6";
> -          sha256 = "1kwyh95l02w3v1ra55c836wayzw8d0m14ab7wf0ynhhyp3k2p9hv";
> +          rev = "e128ab0d624ce7beb08eb9656bb260c597a46d0a";
> +          sha256 = "0jj8zrl3dh9fq71jc8msx3f3ifb2vjcb37nl0w4sa8sdhfff74pv";
>          };
>        });
>        spirv-headers = spirv-tools.overrideAttrs (_: {

This is a typo right? It should be:

```suggestion
      spirv-headers = spirv-headers.overrideAttrs (_: {
```
