From: "locallycompact" <locallycompact@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashlink: init at 1.11
Date: Sun, 14 Mar 2021 17:03:08 +0000
Message-ID: <116321.rc593930650@nixpkgs.nixlore.dev>
In-Reply-To: <116321.rc593929327@nixpkgs.nixlore.dev>
References: <116321@nixpkgs.nixlore.dev> <116321.rc593929327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116321#discussion_r593930650
X-GitHub-Login: locallycompact
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hashlink/default.nix b/pkgs/development/compilers/hashlink/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mkdir -p $out/include
> +    cp hl $out/bin
> +    cp libhl.so *.hdll $out/lib
> +    cp src/hl.h src/hlc.h src/hlc_main.c $out/include
> +  '';
> +
> +  dontPatchELF = true;
> +  dontStrip = true;

I don't know what this is for. I just copied this from compilers/neko which is the most similar thing I can think of.
