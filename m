From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Wed, 18 Jan 2023 07:00:47 +0000
Message-ID: <194634.rc1073157093@nixpkgs.nixlore.dev>
In-Reply-To: <194634.patch.d231d18e4aa5@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev> <194634.patch.d231d18e4aa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r1073157093
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/15/default.nix b/pkgs/development/compilers/llvm/15/default.nix
> @@ -0,0 +1,354 @@
> [...]
> +    repo = "llvm-project";
> +    inherit rev sha256;
> +  };
> +
> +  inherit (releaseInfo) release_version version;
> +
> +  llvm_meta = {
> +    license     = lib.licenses.ncsa;

is llvm currently licensed under "Apache-v2.0-with-LLVM-exceptions"?

See https://llvm.org/LICENSE.txt
