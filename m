From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfp: 0.5.5 -> 1.0.0
Date: Wed, 31 Aug 2022 23:28:20 +0000
Message-ID: <188847.rc960101185@nixpkgs.nixlore.dev>
In-Reply-To: <188847.rc957748988@nixpkgs.nixlore.dev>
References: <188847@nixpkgs.nixlore.dev> <188847.rc957748988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188847#discussion_r960101185
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zfp/default.nix b/pkgs/tools/compression/zfp/default.nix
> @@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://computing.llnl.gov/projects/zfp";
>      description = "Library for random-access compression of floating-point arrays";
>      license = licenses.bsd3;
> -    maintainers = [ maintainers.spease ];
> +    maintainers = with maintainers; [ spease atila ];
>      # 64-bit only
>      platforms = platforms.aarch64 ++ platforms.x86_64;

Thanks for the review! Fixed! But darwin_x86 is still failling.
