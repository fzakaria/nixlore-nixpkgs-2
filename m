From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babelfish: add meta.platforms
Date: Wed, 13 Jan 2021 07:12:32 +0000
Message-ID: <109178.rc556304845@nixpkgs.nixlore.dev>
In-Reply-To: <109178.rc556120023@nixpkgs.nixlore.dev>
References: <109178@nixpkgs.nixlore.dev> <109178.rc556120023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109178#discussion_r556304845
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/babelfish.nix b/pkgs/shells/fish/babelfish.nix
> @@ -17,5 +17,6 @@ buildGoModule rec {
>      homepage = "https://github.com/bouk/babelfish";
>      license = licenses.mit;
>      maintainers = with maintainers; [ bouk kevingriffin ];
> +    platforms = platforms.unix;

in master:
```
nix-repl> babelfish.meta.platforms
[ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "mipsel-linux" "i686-linux" "x86_64-linux" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "x86_64-darwin" "i686-darwin" "aarch64-darwin" "armv7a-darwin" ]
```
