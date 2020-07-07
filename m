From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Alegreya
Date: Tue, 07 Jul 2020 18:45:51 +0000
Message-ID: <90245.rc451071169@nixpkgs.nixlore.dev>
In-Reply-To: <90245.rc450947849@nixpkgs.nixlore.dev>
References: <90245@nixpkgs.nixlore.dev> <90245.rc450947849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90245#discussion_r451071169
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/alegreya-sans/default.nix b/pkgs/data/fonts/alegreya-sans/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    repo = "Alegreya-Sans";
> +    rev = "v${version}";
> +    sha256 = "0xz5lq9fh0pj02ifazhddzh792qkxkz1z6ylj26d93wshc90jl5g";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share
> +    cp -r fonts $out/share/

It actually needs more lines, as each of the font file type subdirectories needs to be handled separately, but it should produce a slightly neater result in terms of directories and permissions, so I've done it anyway.
