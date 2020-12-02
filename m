From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Wed, 02 Dec 2020 16:08:55 +0000
Message-ID: <105709.rc534289945@nixpkgs.nixlore.dev>
In-Reply-To: <105709.patch.a7d6c39c3c7b@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.patch.a7d6c39c3c7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r534289945
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/prjxray-tools/default.nix b/pkgs/development/compilers/prjxray-tools/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner  = "SymbiFlow";
> +    repo   = "prjxray";
> +    fetchSubmodules = true;
> +    rev    = "ac8d30e3fe2029122408888d2313844b3e0c265b";
> +    sha256 = "1ag7dk12hdhip821crwinncp8vgyzs0r85l1h2vbgn61lnxc7f4h";
> +  };
> +
> +  enableParallelBuilding = true;

`enableParallelBuilding` is unnecessary https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md
