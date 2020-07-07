From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Alegreya
Date: Tue, 07 Jul 2020 15:21:31 +0000
Message-ID: <90245.rc450947849@nixpkgs.nixlore.dev>
In-Reply-To: <90245.patch.b4308f8a3316@nixpkgs.nixlore.dev>
References: <90245@nixpkgs.nixlore.dev> <90245.patch.b4308f8a3316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90245#discussion_r450947849
X-GitHub-Login: puzzlewolf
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

Nitpick: You could use the `install` command to make this a one-liner.
