From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Mon, 09 Oct 2023 20:20:39 +0000
Message-ID: <258328.rc1350757442@nixpkgs.nixlore.dev>
In-Reply-To: <258328.rc1350054941@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev> <258328.rc1350054941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#discussion_r1350757442
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/gpu-accel.chapter.md b/nixos/doc/manual/configuration/gpu-accel.chapter.md
> @@ -26,7 +26,7 @@ directory which is scanned by the ICL loader for ICD files. For example:
> 
>  ```ShellSession
>  $ export \
> -  OCL_ICD_VENDORS=`nix-build '<nixpkgs>' --no-out-link -A rocm-opencl-icd`/etc/OpenCL/vendors/
> +  OCL_ICD_VENDORS=`nix-build '<nixpkgs>' --no-out-link -A clr.icd`/etc/OpenCL/vendors/

@Madouura I may be misunderstanding, but I think they were asking why this is `clr.icd` and not `rocmPackages.clr.icd`?
