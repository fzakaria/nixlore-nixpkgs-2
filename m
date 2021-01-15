From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 4.100 -> 4.108
Date: Fri, 15 Jan 2021 07:00:50 +0000
Message-ID: <109249.rc557921361@nixpkgs.nixlore.dev>
In-Reply-To: <109249.patch.fadd2aa2d490@nixpkgs.nixlore.dev>
References: <109249@nixpkgs.nixlore.dev> <109249.patch.fadd2aa2d490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109249#discussion_r557921361
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/verilator/default.nix b/pkgs/applications/science/electronics/verilator/default.nix
> @@ -1,22 +1,21 @@
> [...]
>  
>    enableParallelBuilding = true;
>    buildInputs = [ perl ];
> -  nativeBuildInputs = [ flex bison ];
> +  nativeBuildInputs = [ flex bison python3 ];
>  
> -  # these tests need some interpreter paths patched early on...
> -  doCheck = false;

This needs to be reverted, because the tests still seem to fail.
