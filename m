From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ida-free: init at 8.2.230124
Date: Thu, 23 Feb 2023 16:38:25 +0000
Message-ID: <217753.rc1115962691@nixpkgs.nixlore.dev>
In-Reply-To: <217753.rc1115913965@nixpkgs.nixlore.dev>
References: <217753@nixpkgs.nixlore.dev> <217753.rc1115913965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217753#discussion_r1115962691
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/ida-free/default.nix b/pkgs/development/tools/analysis/ida-free/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +    comment = "Freeware version of the world's smartest and most feature-full disassembler";
> +    desktopName = "IDA Free";
> +    genericName = "Interactive Disassembler";
> +    categories = [ "Development" ];
> +  };
> +
> +  ldLibraryPath = lib.makeLibraryPath [
> +    stdenv.cc.cc

`libstdc++.so.6`
