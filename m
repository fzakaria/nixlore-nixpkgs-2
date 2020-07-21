From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: add a section about Vulkan drivers
Date: Tue, 21 Jul 2020 17:45:20 +0000
Message-ID: <93591.rc458277965@nixpkgs.nixlore.dev>
In-Reply-To: <93591.patch.350f1d64af88@nixpkgs.nixlore.dev>
References: <93591@nixpkgs.nixlore.dev> <93591.patch.350f1d64af88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93591#discussion_r458277965
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/gpu-accel.xml b/nixos/doc/manual/configuration/gpu-accel.xml
> @@ -101,4 +101,93 @@ ROCR_EXT_DIR=`nix-build '&lt;nixpkgs&gt;' --no-out-link -A rocm-runtime-ext`/lib
> [...]
> +    <para>
> +     By default, if <xref linkend="opt-hardware.opengl.driSupport"/> is enabled,
> +     <package>mesa</package> is installed and provides Vulkan for supported hardware.
> +    </para>
> +
> +    <para>
> +      Similar to OpenCL, Vulkan drivers are loaded through the <emphasis>Installable Client
> +      Driver</emphasis> (ICD) mechanism. ICD files for Vulkan are json files that specify

```suggestion
      Driver</emphasis> (ICD) mechanism. ICD files for Vulkan are JSON files that specify
```
