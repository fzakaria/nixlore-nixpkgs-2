From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] urbit: 0.7.3 -> 1.15
Date: Sun, 01 Jan 2023 01:15:46 +0000
Message-ID: <208483.rc1059693994@nixpkgs.nixlore.dev>
In-Reply-To: <208483.patch.0c41362df9c9@nixpkgs.nixlore.dev>
References: <208483@nixpkgs.nixlore.dev> <208483.patch.0c41362df9c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208483#discussion_r1059693994
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/urbit/softfloat3.nix b/pkgs/misc/urbit/softfloat3.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  installPhase = ''
> +    mkdir -p $out/{lib,include}
> +    cp $src/source/include/*.h $out/include/
> +    cp softfloat.a $out/lib/libsoftfloat3.a
> +  '';
> +
> +  inherit enableParallelBuilding;

same as above
