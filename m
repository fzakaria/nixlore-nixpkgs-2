From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfp: 0.5.5 -> 1.0.0
Date: Fri, 02 Sep 2022 12:27:01 +0000
Message-ID: <188847.rc961623956@nixpkgs.nixlore.dev>
In-Reply-To: <188847.rc957748988@nixpkgs.nixlore.dev>
References: <188847@nixpkgs.nixlore.dev> <188847.rc957748988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188847#discussion_r961623956
X-GitHub-Login: SuperSandro2000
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

I would suggest to mark darwin broken.
