From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiocron: init at 1.7
Date: Sun, 14 Nov 2021 20:19:16 +0000
Message-ID: <145003.rc748903236@nixpkgs.nixlore.dev>
In-Reply-To: <145003.rc747700417@nixpkgs.nixlore.dev>
References: <145003@nixpkgs.nixlore.dev> <145003.rc747700417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145003#discussion_r748903236
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiocron/default.nix b/pkgs/development/python-modules/aiocron/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  '';
> +
> +  pythonImportsCheck = [ "aiocron" ];
> +
> +  meta = with lib; {
> +    description = "Crontabs for asyncio";
> +    homepage = "https://github.com/gawel/aiocron/";
> +    license = licenses.mit;

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/cpython/default.nix#L505

```
nix-repl> legacyPackages.x86_64-linux.python3Packages.aiocron.meta.platforms
[ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "i686-linux" "m68k-linux" "mipsel-linux" "powerpc64-linux" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "s390-linux" "s390x-linux" "x86_64-linux" "x86_64-darwin" "i686-darwin" "aarch64-darwin" "armv7a-darwin" ]
```

Yeah, looks like you're right.
