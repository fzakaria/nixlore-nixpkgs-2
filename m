From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] craftos-pc: support for darwin
Date: Mon, 03 Nov 2025 06:44:39 +0000
Message-ID: <240092.rc2485461309@nixpkgs.nixlore.dev>
In-Reply-To: <240092.rc2485433069@nixpkgs.nixlore.dev>
References: <240092@nixpkgs.nixlore.dev> <240092.rc2485433069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240092#discussion_r2485461309
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/craftos-pc/package.nix b/pkgs/by-name/cr/craftos-pc/package.nix
> @@ -83,21 +87,34 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      mkdir -p $out/bin $out/lib $out/share/craftos $out/include
>      DESTDIR=$out/bin make install
> -    cp ./craftos2-lua/src/liblua.so $out/lib
> -    patchelf --replace-needed craftos2-lua/src/liblua.so liblua.so $out/bin/craftos
> +    ${

Thanks
