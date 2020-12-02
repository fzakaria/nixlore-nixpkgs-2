From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Wed, 02 Dec 2020 20:33:45 +0000
Message-ID: <105709.rc534463149@nixpkgs.nixlore.dev>
In-Reply-To: <105709.patch.a7d6c39c3c7b@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.patch.a7d6c39c3c7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r534463149
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/prjxray-tools/default.nix b/pkgs/development/compilers/prjxray-tools/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  enableParallelBuilding = true;
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ ];
> +
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Documenting the Xilinx 7-series bit-stream format.";

```suggestion
    description = "Documenting the Xilinx 7-series bit-stream format";
```
