From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Wed, 02 Dec 2020 20:55:27 +0000
Message-ID: <105709.rc534475193@nixpkgs.nixlore.dev>
In-Reply-To: <105709.rc534460157@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.rc534460157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r534475193
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/symbiflow-yosys-plugins/default.nix b/pkgs/development/compilers/symbiflow-yosys-plugins/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    ./make.patch
> +  ];
> +
> +  stripLen = 1;
> +
> +  enableParallelBuilding = true;
> +
> +  nativeBuildInputs = [ symbiflow-yosys ];

As I recall it's used to build some verilog files. It's not used in actual linking.
