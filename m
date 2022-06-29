From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmscon: unstable-2018-09-07 -> 9.0.0
Date: Wed, 29 Jun 2022 02:35:14 +0000
Message-ID: <178749.rc909145208@nixpkgs.nixlore.dev>
In-Reply-To: <178749.rc909144478@nixpkgs.nixlore.dev>
References: <178749@nixpkgs.nixlore.dev> <178749.rc909144478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178749#discussion_r909145208
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kmscon/default.nix b/pkgs/os-specific/linux/kmscon/default.nix
> @@ -1,46 +1,67 @@
> [...]
> +    meson
> +    ninja
>      docbook_xsl
>      pkg-config
>    ];
>  
> +  patches = [
> +    # https://github.com/Aetf/kmscon/commit/b65f4269b03de580923ab390bde795e7956b633f

Oh, true. Removed.
