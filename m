From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstrophe: 0.10.0 -> 0.10.1
Date: Fri, 15 Jan 2021 17:40:16 +0000
Message-ID: <107644.rc558462753@nixpkgs.nixlore.dev>
In-Reply-To: <107644.patch.58899f1454bf@nixpkgs.nixlore.dev>
References: <107644@nixpkgs.nixlore.dev> <107644.patch.58899f1454bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107644#discussion_r558462753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libstrophe/default.nix b/pkgs/development/libraries/libstrophe/default.nix
> @@ -37,8 +33,10 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    license = with licenses; [ gpl3Only mit ];
>      platforms = platforms.unix;
> +    broken = stdenv.isDarwin;
>      maintainers = with maintainers; [ devhell flosse ];
>    };
> -}
> +}

Add the final new line back.
