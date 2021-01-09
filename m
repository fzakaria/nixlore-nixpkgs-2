From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Sat, 09 Jan 2021 17:16:27 +0000
Message-ID: <105709.rc554449902@nixpkgs.nixlore.dev>
In-Reply-To: <105709.rc554436701@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.rc554436701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r554449902
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/symbiflow-yosys/default.nix b/pkgs/development/compilers/symbiflow-yosys/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +      sha256 = "14cgv34vz5ljkcms6nrv19vqws2hs8bgjgffk5q03cbxnm2jxv5s";
> +    };
> +
> +    passthru.rev = src.rev;
> +  });
> +in
> +
> +stdenv.mkDerivation rec {

Would that not be better than separately maintain `symbiflow-yosys` and `yosys`?
