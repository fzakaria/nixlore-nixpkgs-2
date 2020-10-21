From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc:8.10.2Binary bootstrap for 8.8 on aarch64 (NixOS#97407)
Date: Wed, 21 Oct 2020 00:48:12 +0000
Message-ID: <101214.rc508924548@nixpkgs.nixlore.dev>
In-Reply-To: <101214.patch.1c2ee215abdf@nixpkgs.nixlore.dev>
References: <101214@nixpkgs.nixlore.dev> <101214.patch.1c2ee215abdf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101214#discussion_r508924548
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.2-binary.nix b/pkgs/development/compilers/ghc/8.10.2-binary.nix
> @@ -169,6 +190,11 @@ stdenv.mkDerivation rec {
> [...]
> -  meta.license = stdenv.lib.licenses.bsd3;
> -  meta.platforms = ["x86_64-linux" "armv7l-linux" "aarch64-linux" "i686-linux" "x86_64-darwin"];
> +  meta = {
> +    homepage = "http://haskell.org/ghc";
> +    description = "The Glasgow Haskell Compiler";
> +    license = stdenv.lib.licenses.bsd3;
> +    platforms = ["x86_64-linux" "armv7l-linux" "aarch64-linux" "i686-linux" "x86_64-darwin"];
> +    maintainers = with stdenv.lib.maintainers; [ lostnet ];

:+1:
