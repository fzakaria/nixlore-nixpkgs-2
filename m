From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa 22.3.1
Date: Fri, 02 Dec 2022 15:58:23 +0000
Message-ID: <204125.rc1038287870@nixpkgs.nixlore.dev>
In-Reply-To: <204125.patch.cdf92e56f7e5@nixpkgs.nixlore.dev>
References: <204125@nixpkgs.nixlore.dev> <204125.patch.cdf92e56f7e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204125#discussion_r1038287870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -188,12 +198,13 @@ self = stdenv.mkDerivation {
>      mkdir -p $opencl/lib
>      mv -t "$opencl/lib/"     \
>        $out/lib/gallium-pipe   \
> -      $out/lib/libMesaOpenCL*
> +      $out/lib/lib*OpenCL*
>  
> -    # We construct our own .icd file that contains an absolute path.
> +    # We construct our own .icd files that contain absolute paths.

```suggestion
    # We construct our own .icd files that contains absolute paths.
```
