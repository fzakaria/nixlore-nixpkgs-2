From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seren: init at 0.0.21
Date: Mon, 19 Apr 2021 04:27:21 +0000
Message-ID: <119837.rc615535505@nixpkgs.nixlore.dev>
In-Reply-To: <119837.rc615480846@nixpkgs.nixlore.dev>
References: <119837@nixpkgs.nixlore.dev> <119837.rc615480846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119837#discussion_r615535505
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/seren/default.nix b/pkgs/applications/networking/instant-messengers/seren/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      "x86_64-linux" "i686-linux"
> +      "aarch64-linux" "armv7l-linux" "armv7a-linux" "armv6l-linux" "armv5tel-linux"
> +      "riscv64-linux"
> +      "powerpc64-linux"
> +    ];
> +  };
> +}
> +

I doubt that most parts of riscv32-linux compile. Platforms right now is mostly about x86_64, aarch64 linux and mac. You can find more information about how well we support each platform here https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md. risc is not even on that list and would probably be tier 4 or lower.
