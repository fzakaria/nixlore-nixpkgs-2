From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] isabelle: 2020 -> 2021
Date: Sun, 07 Mar 2021 16:20:47 +0000
Message-ID: <115339.rc589053233@nixpkgs.nixlore.dev>
In-Reply-To: <115339.patch.7dc2e39a49b2@nixpkgs.nixlore.dev>
References: <115339@nixpkgs.nixlore.dev> <115339.patch.7dc2e39a49b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115339#discussion_r589053233
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/isabelle/sha1.nix b/pkgs/applications/science/logic/isabelle/sha1.nix
> @@ -0,0 +1,27 @@
> [...]
> +    $LD $LDFLAGS sha1.o -o libsha1.so
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/lib
> +    cp libsha1.so $out/lib/libsha1.so
> +  '';
> +

Little meta section wouldn't hurt.
