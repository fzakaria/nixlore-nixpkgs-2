From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrangel: 6.4.0 -> 6.8.0
Date: Fri, 09 Apr 2021 09:18:42 +0000
Message-ID: <118886.rc610477455@nixpkgs.nixlore.dev>
In-Reply-To: <118886.patch.4f63854738bc@nixpkgs.nixlore.dev>
References: <118886@nixpkgs.nixlore.dev> <118886.patch.4f63854738bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118886#discussion_r610477455
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrangel/default.nix b/pkgs/applications/radio/sdrangel/default.nix
> @@ -61,11 +85,11 @@ mkDerivation rec {
> [...]
>      '';
>      homepage = "https://github.com/f4exb/sdrangel";
>      license = licenses.gpl3Plus;
> -    platforms = platforms.linux;
>      maintainers = with maintainers; [ alkeryn ];
> +    platforms = platforms.linux;
>    };
>  }

Do we have a formatter for meta? I can never remember in which order things should go.
