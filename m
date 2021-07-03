From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/doc: convert Chapter 7, 9, 10, 11, 12, 14, 15, 48 to CommonMark
Date: Sat, 03 Jul 2021 16:32:58 +0000
Message-ID: <129121.rc663383780@nixpkgs.nixlore.dev>
In-Reply-To: <129121.rc663383763@nixpkgs.nixlore.dev>
References: <129121@nixpkgs.nixlore.dev> <129121.rc663383763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129121#discussion_r663383780
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/gpu-accel.chapter.md b/nixos/doc/manual/configuration/gpu-accel.chapter.md
> @@ -0,0 +1,204 @@
> [...]
> +
> +```ShellSession
> +$ export \
> +  OCL_ICD_VENDORS=`nix-build '<nixpkgs>' --no-out-link -A rocm-opencl-icd`/etc/OpenCL/vendors/
> +```
> +
> +The second mechanism is to add the OpenCL driver package to
> +[`hardware.opengl.extraPackages`](options.html#opt-hardware.opengl.extraPackages).

Also, you can use automatic links when you omit the link text.
