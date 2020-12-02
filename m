From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Wed, 02 Dec 2020 20:31:23 +0000
Message-ID: <105709.rc534461967@nixpkgs.nixlore.dev>
In-Reply-To: <105709.patch.44fbc60abdf4@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.patch.44fbc60abdf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r534461967
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/symbiflow-yosys-plugins/default.nix b/pkgs/development/compilers/symbiflow-yosys-plugins/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +, symbiflow-yosys
> +, zlib
> +, readline
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname   = "symbiflow-yosys-plugins";
> +  version = "1.0.0.7-0060-g7454cd6";

The `g7454cd6` doesn't seem to match the value of `rev`. Where it came from?
