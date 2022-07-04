From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halide: 10.0.0 -> 14.0.0
Date: Mon, 04 Jul 2022 16:45:37 +0000
Message-ID: <180015.rc913146642@nixpkgs.nixlore.dev>
In-Reply-To: <180015.rc913145481@nixpkgs.nixlore.dev>
References: <180015@nixpkgs.nixlore.dev> <180015.rc913145481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180015#discussion_r913146642
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
> @@ -60,6 +58,6 @@ llvmPackages.stdenv.mkDerivation rec {
>      homepage = "https://halide-lang.org";
>      license = licenses.mit;
>      platforms = platforms.all;
> -    maintainers = [ maintainers.ck3d ];
> +    maintainers = with maintainers; [ ck3d atila ];

oh thx, I will remove them then
