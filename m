From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mesa: 22.1.7 -> 22.2.1
Date: Thu, 13 Oct 2022 18:11:40 +0000
Message-ID: <195687.rc994970101@nixpkgs.nixlore.dev>
In-Reply-To: <195687.rc993696550@nixpkgs.nixlore.dev>
References: <195687@nixpkgs.nixlore.dev> <195687.rc993696550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195687#discussion_r994970101
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -5,9 +5,10 @@
>  , llvmPackages, libffi, libomxil-bellagio, libva-minimal
>  , libelf, libvdpau
>  , libglvnd, libunwind
> -, vulkan-loader
> +, vulkan-loader, glslang
>  , galliumDrivers ? ["auto"]
>  , vulkanDrivers ? ["auto"]
> +, videoCodecs ? [ "h264dec" "h264enc" "h265dec" "h265enc" "vc1dec" ]

Sounds OK to me.
