From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 5.002 -> 5.006
Date: Mon, 06 Feb 2023 22:34:07 +0000
Message-ID: <214958.rc1097989337@nixpkgs.nixlore.dev>
In-Reply-To: <214958.patch.c37fedf985c2@nixpkgs.nixlore.dev>
References: <214958@nixpkgs.nixlore.dev> <214958.patch.c37fedf985c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214958#discussion_r1097989337
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/verilator/default.nix b/pkgs/applications/science/electronics/verilator/default.nix
> @@ -1,37 +1,31 @@
> [...]
> -    patchShebangs \
> -      src/flexfix \
> -      src/vlcovgen \
> -      bin/verilator \
> -      bin/verilator_coverage \
> -      test_regress/driver.pl \
> -      test_regress/t/*.pl
> +  preBuild = ''

postPatch
