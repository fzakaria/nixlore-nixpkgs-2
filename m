From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: move pkg-config into nativeBuildInputs
Date: Thu, 31 Mar 2022 11:18:29 +0000
Message-ID: <166504.rc839490948@nixpkgs.nixlore.dev>
In-Reply-To: <166504.patch.110751e97f80@nixpkgs.nixlore.dev>
References: <166504@nixpkgs.nixlore.dev> <166504.patch.110751e97f80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166504#discussion_r839490948
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/aliceml/default.nix b/pkgs/development/compilers/aliceml/default.nix
> @@ -16,12 +16,13 @@ stdenv.mkDerivation {
>      sha256 = "0mgc6llbq166jmlq3alvagqsg3730670zvbwwkdgsqklw70v9355";
>    };
>  
> +  nativeBuildInputs = [ pkg-config ];
>    buildInputs = [
>      stdenv gcc glibc
>      libtool gnumake autoconf automake
>      file which zsh m4 gtk2 zlib gmp

`libtool` throught `which` probably too.
