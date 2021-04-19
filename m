From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.doubles.all: reorganize
Date: Mon, 19 Apr 2021 11:57:40 +0000
Message-ID: <119833.rc615783272@nixpkgs.nixlore.dev>
In-Reply-To: <119833.rc615653153@nixpkgs.nixlore.dev>
References: <119833@nixpkgs.nixlore.dev> <119833.rc615653153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119833#discussion_r615783272
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
> @@ -3,53 +3,53 @@ let
> [...]
> +    linux = [
> +      "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux"
> +      "armv7l-linux" "i686-linux" "mipsel-linux" "powerpc64-linux"
> +      "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "x86_64-linux"
> +    ];
>  
> -    "x86_64-redox"
> +    mmix = [ "mmix-mmixware" ];

You're absolutely right.  Fixed, and thanks for catching it.
