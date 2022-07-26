From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add MicroBlaze architecture
Date: Tue, 26 Jul 2022 21:31:26 +0000
Message-ID: <178310.rc930430354@nixpkgs.nixlore.dev>
In-Reply-To: <178310.patch.4db467f7e921@nixpkgs.nixlore.dev>
References: <178310@nixpkgs.nixlore.dev> <178310.patch.4db467f7e921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178310#discussion_r930430354
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
> @@ -26,9 +26,10 @@ let
> [...]
>      # Linux
>      "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux"
> -    "armv7l-linux" "i686-linux" "m68k-linux" "mipsel-linux" "mips64el-linux"
> -    "powerpc64-linux" "powerpc64le-linux" "riscv32-linux"
> -    "riscv64-linux" "s390-linux" "s390x-linux" "x86_64-linux"
> +    "armv7l-linux" "i686-linux" "m68k-linux" "microblaze-linux"
> +    "microblazeel-linux" "mipsel-linux" "mips64el-linux" "powerpc64-linux"
> +    "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "s390-linux"

I'm wondering why we do this, it would make diffs nicer if everything was below each other (and I think it'd help readability in general too)
