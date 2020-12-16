From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Wed, 16 Dec 2020 06:06:18 +0000
Message-ID: <105709.rc544005619@nixpkgs.nixlore.dev>
In-Reply-To: <105709@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r544005619
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/symbiflow-yosys/make.patch b/pkgs/development/compilers/symbiflow-yosys/make.patch
> @@ -0,0 +1,127 @@
> [...]
> +-# CONFIG := gcc
> +-# CONFIG := gcc-4.8
> +-# CONFIG := afl-gcc
> +-# CONFIG := emcc
> +-# CONFIG := wasi
> +-# CONFIG := mxe
> +-# CONFIG := msys2
> +-# CONFIG := msys2-64

This looks unrelated.
