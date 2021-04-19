From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seren: init at 0.0.21
Date: Mon, 19 Apr 2021 00:34:41 +0000
Message-ID: <119837.rc615483968@nixpkgs.nixlore.dev>
In-Reply-To: <119837.rc615480846@nixpkgs.nixlore.dev>
References: <119837@nixpkgs.nixlore.dev> <119837.rc615480846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119837#discussion_r615483968
X-GitHub-Login: MatthewCroughan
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

platforms.linux would be less accurate though wouldn't it? I confirmed all the packages in my list, it does not compile for the rest, such as riscv32-linux.
