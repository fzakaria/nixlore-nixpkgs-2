From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riscv-gnu-toolchain-*: init at 2023.01.04
Date: Mon, 06 Feb 2023 20:42:29 +0000
Message-ID: <214185.rc1097897424@nixpkgs.nixlore.dev>
In-Reply-To: <214185.rc1094620544@nixpkgs.nixlore.dev>
References: <214185@nixpkgs.nixlore.dev> <214185.rc1094620544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214185#discussion_r1097897424
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/riscv-gnu-toolchain/default.nix b/pkgs/development/compilers/riscv-gnu-toolchain/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  preConfigure = "patchShebangs .";
> +
> +  src = fetchFromGitHub {
> +    owner = "riscv-collab";
> +    repo = "riscv-gnu-toolchain";
> +    rev = version;
> +    hash = "sha256-PXPQ/ho+fOudZRErnyQZTVFdceWGBF+geo+3y0tkNm4=";
> +  };

turns out the patching isn't necessary, its just leftover from when i was trying to get it working

one of curl, wget and ftp is needed for the configure
