From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Sat, 09 Jan 2021 22:43:39 +0000
Message-ID: <105709.rc554481845@nixpkgs.nixlore.dev>
In-Reply-To: <105709.patch.c1674d2acefd@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.patch.c1674d2acefd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r554481845
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/symbiflow-yosys/default.nix b/pkgs/development/compilers/symbiflow-yosys/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +    owner  = "SymbiFlow";
> +    repo   = "yosys";
> +    rev    = "d8b2d1a2b1a93057678cf49bb8f0329f191faba1";
> +    sha256 = "1w8jnqzabvzixjllhb6ak2n2gmjvsn6qd996i7z70bsq5rgdkq9g";
> +  };
> +
> +  enableParallelBuilding = true;
> +  nativeBuildInputs = [ pkgconfig protobuf flex bison python3 ];

```suggestion
  nativeBuildInputs = [ pkg-config protobuf flex bison python3 ];
```
usage of the pkgconfig alias is discouraged for new additions.
