From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-llvm-cov: 0.5.16 -> 0.5.17
Date: Sat, 22 Apr 2023 10:17:17 +0000
Message-ID: <227558.rc1174362219@nixpkgs.nixlore.dev>
In-Reply-To: <227558.rc1174356425@nixpkgs.nixlore.dev>
References: <227558@nixpkgs.nixlore.dev> <227558.rc1174356425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227558#discussion_r1174362219
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-llvm-cov/default.nix b/pkgs/development/tools/rust/cargo-llvm-cov/default.nix
> @@ -6,13 +6,13 @@
> [...]
> -  version = "0.5.16";
> +  version = "0.5.17";
>  
>    src = fetchzip {
>      url = "https://crates.io/api/v1/crates/${pname}/${version}/download#${pname}-${version}.tar.gz";
> -    sha256 = "sha256-aVvYQ9/04juse89EzYY6f9HEwRHjZxbDnuJpX6jzlbc=";
> +    sha256 = "sha256-kU8Wq0BRE/Tajmi/PV6dja9HJy0lbZwzGuMIXDnFUw0=";
>    };

Feel free to submit a patch for that.
