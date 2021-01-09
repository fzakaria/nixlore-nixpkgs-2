From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Sat, 09 Jan 2021 14:05:54 +0000
Message-ID: <105709.rc554431028@nixpkgs.nixlore.dev>
In-Reply-To: <105709.patch.f738b9284c99@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.patch.f738b9284c99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r554431028
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-prjxray/default.nix b/pkgs/development/python-modules/python-prjxray/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "Documenting the Xilinx 7-series bit-stream format";
> +    homepage    = "https://github.com/SymbiFlow/prjxray";
> +    license     = licenses.isc;
> +    platforms   = platforms.all;

Please remove this line - not needed for `buildPythonPackage`
