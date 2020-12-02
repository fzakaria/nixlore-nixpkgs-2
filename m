From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Wed, 02 Dec 2020 16:09:53 +0000
Message-ID: <105709.rc534290756@nixpkgs.nixlore.dev>
In-Reply-To: <105709.patch.d9140d37ad20@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.patch.d9140d37ad20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r534290756
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/symbiflow-vtr/default.nix b/pkgs/development/compilers/symbiflow-vtr/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "SymbiFlow";
> +    repo   = "vtr-verilog-to-routing";
> +    rev    = "8980e46218542888fac879961b13aa7b0fba8432";
> +    sha256 = "1sq7f1f3dzfm48a9vq5nvp0zllby0nasm3pvqab70f4jaq0m1aaa";
> +  };
> +
> +  enableParallelBuilding = true;

same as before
