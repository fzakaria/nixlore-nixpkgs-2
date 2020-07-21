From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: add a section about Vulkan drivers
Date: Tue, 21 Jul 2020 17:43:19 +0000
Message-ID: <93591.rc458276646@nixpkgs.nixlore.dev>
In-Reply-To: <93591.patch.350f1d64af88@nixpkgs.nixlore.dev>
References: <93591@nixpkgs.nixlore.dev> <93591.patch.350f1d64af88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93591#discussion_r458276646
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/gpu-accel.xml b/nixos/doc/manual/configuration/gpu-accel.xml
> @@ -101,4 +101,93 @@ ROCR_EXT_DIR=`nix-build '&lt;nixpkgs&gt;' --no-out-link -A rocm-runtime-ext`/lib
> [...]
> +
> +  <section xml:id="sec-gpu-accel-vulkan">
> +    <title>Vulkan</title>
> +
> +    <para>
> +      <link xlink:href="https://en.wikipedia.org/wiki/Vulkan_(API)">Vulkan</link> is a
> +      graphics and compute API for GPUs. It is used directly by games or indirectly though
> +      compatibility layers like DXVK.

I think DXVK also warrants a link. There doesn't seem to be a Wikipedia page yet, so maybe:

https://github.com/doitsujin/dxvk/wiki

?
