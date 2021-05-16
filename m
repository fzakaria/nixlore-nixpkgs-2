From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: rewrite
Date: Sun, 16 May 2021 12:51:45 +0000
Message-ID: <122945.rc633087813@nixpkgs.nixlore.dev>
In-Reply-To: <122945.rc632673499@nixpkgs.nixlore.dev>
References: <122945@nixpkgs.nixlore.dev> <122945.rc632673499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122945#discussion_r633087813
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/zig/default.nix b/pkgs/development/compilers/zig/default.nix
> @@ -33,12 +43,12 @@ llvmPackages.stdenv.mkDerivation rec {
> [...]
>        "General-purpose programming language and toolchain for maintaining robust, optimal, and reusable software";
> -    homepage = "https://ziglang.org/";
>      license = licenses.mit;
> +    maintainers = with maintainers; [ andrewrk AndersonTorres ];
>      platforms = platforms.unix;
> -    maintainers = [ maintainers.andrewrk ];
>      # See https://github.com/NixOS/nixpkgs/issues/86299
>      broken = stdenv.isDarwin;

@Mic92 

Specifically, `broken = llvmPackages.stdenv.isDarwin;`
