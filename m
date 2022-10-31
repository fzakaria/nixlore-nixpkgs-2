From: "somasis" <somasis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nasin-nanpa: init at 2.5.1
Date: Mon, 31 Oct 2022 22:12:27 +0000
Message-ID: <194817.rc1009916971@nixpkgs.nixlore.dev>
In-Reply-To: <194817.rc1009824309@nixpkgs.nixlore.dev>
References: <194817@nixpkgs.nixlore.dev> <194817.rc1009824309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194817#discussion_r1009916971
X-GitHub-Login: somasis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nasin-nanpa/default.nix b/pkgs/data/fonts/nasin-nanpa/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  dontUnpack = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/share/fonts/opentype
> +    for f in $srcs; do
> +        n=$(stripHash $f)
> +        cp $f $out/share/fonts/opentype/$n

I'll change the variable names, but [using four spaces for shell scripts is the formatting guideline as I understand it](https://nixos.org/manual/nixpkgs/unstable/#sec-syntax).
