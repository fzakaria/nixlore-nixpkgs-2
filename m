From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Thu, 07 Jan 2021 21:58:54 +0000
Message-ID: <105709.rc553614882@nixpkgs.nixlore.dev>
In-Reply-To: <105709.patch.44fbc60abdf4@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.patch.44fbc60abdf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r553614882
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/symbiflow-yosys-plugins/default.nix b/pkgs/development/compilers/symbiflow-yosys-plugins/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    owner  = "SymbiFlow";
> +    repo   = "yosys-symbiflow-plugins";
> +    rev    = "7454cd6b5e4fd22854e2ada219a5e3c3a06e0717";
> +    sha256 = "0r9r31p7fy4ylfrwvwlbivq5a03xrph34blxbxzx2c8bc02mbv0s";
> +  };
> +
> +  patches = [
> +    ./make.patch

@Mic92 is right, this patch is not needed. Only `:=` assignments are not overridable in make.
