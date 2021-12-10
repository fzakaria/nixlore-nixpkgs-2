From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: add mipsel/riscv64/s390x support
Date: Fri, 10 Dec 2021 08:15:50 +0000
Message-ID: <150005.rc766461471@nixpkgs.nixlore.dev>
In-Reply-To: <150005.patch.e42adefce1f4@nixpkgs.nixlore.dev>
References: <150005@nixpkgs.nixlore.dev> <150005.patch.e42adefce1f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150005#discussion_r766461471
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

Was this removed in go_1_17?
