From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Thu, 03 Dec 2020 08:00:28 +0000
Message-ID: <105709.rc534860631@nixpkgs.nixlore.dev>
In-Reply-To: <105709.rc534461967@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.rc534461967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r534860631
X-GitHub-Login: CajuM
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

I seem to have miss-copied, I forgot the 8th hex digit.
