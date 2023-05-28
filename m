From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems.doubles: add missing MIPS linux doubles
Date: Sun, 28 May 2023 22:33:22 +0000
Message-ID: <232885.rc1208676920@nixpkgs.nixlore.dev>
In-Reply-To: <232885.rc1199410139@nixpkgs.nixlore.dev>
References: <232885@nixpkgs.nixlore.dev> <232885.rc1199410139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232885#discussion_r1208676920
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
> @@ -27,7 +27,9 @@ let
>      # Linux
>      "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux"
>      "armv7l-linux" "i686-linux" "loongarch64-linux" "m68k-linux" "microblaze-linux"
> -    "microblazeel-linux" "mipsel-linux" "mips64el-linux" "powerpc64-linux"
> +    "microblazeel-linux" "mips-linux" "mips64-linux" "mips64el-linux"
> +    "mipsel-linux" "mipsisa32r6-linux" "mipsisa32r6el-linux"
> +    "mipsisa64r6-linux" "mipsisa64r6el-linux" "powerpc64-linux"

IMHO these long lists of doubles should be generated with something like `lib.cartesianProductOfSets` but that's for another PR...
