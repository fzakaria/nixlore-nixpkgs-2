From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: add mipsel/riscv64/s390x support
Date: Fri, 10 Dec 2021 08:17:15 +0000
Message-ID: <150005.rc766462251@nixpkgs.nixlore.dev>
In-Reply-To: <150005.rc766461471@nixpkgs.nixlore.dev>
References: <150005@nixpkgs.nixlore.dev> <150005.rc766461471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150005#discussion_r766462251
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.17.nix b/pkgs/development/compilers/go/1.17.nix
> @@ -40,9 +40,14 @@ let
>      "armv5tel" = "arm";
>      "armv6l" = "arm";
>      "armv7l" = "arm";
> +    "mips" = "mips";

No. It's still in master: https://github.com/golang/go/blob/8ff254e30ba9d9c13747fe42213c3f54b47c58e7/src/cmd/dist/build.go#L62
