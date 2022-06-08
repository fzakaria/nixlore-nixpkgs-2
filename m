From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Wed, 08 Jun 2022 16:11:45 +0000
Message-ID: <171577.rc892580903@nixpkgs.nixlore.dev>
In-Reply-To: <171577.rc892060302@nixpkgs.nixlore.dev>
References: <171577@nixpkgs.nixlore.dev> <171577.rc892060302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171577#discussion_r892580903
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/playwright/default.nix b/pkgs/development/python-modules/playwright/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    "playwright"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python version of the Playwright testing and automation library";
> +    homepage = "https://github.com/microsoft/playwright-python/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ techknowlogick ];

I meant this covers some platforms that aren't in that upstream file:
```nix
nix-repl> playwright.meta.platforms
[ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "i686-linux" "m68k-linux" "mipsel-linux" "mips64el-linux" "powerpc64-linux" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "s390-linux" "s390x-linux" "x86_64-linux" "x86_64-darwin" "i686-darwin" "aarch64-darwin" "armv7a-darwin" ]
```
