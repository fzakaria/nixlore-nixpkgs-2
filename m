From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iaito: 5.7.0 -> 5.7.2
Date: Tue, 02 Aug 2022 14:02:07 +0000
Message-ID: <184625.rc935636488@nixpkgs.nixlore.dev>
In-Reply-To: <184625.rc935174465@nixpkgs.nixlore.dev>
References: <184625@nixpkgs.nixlore.dev> <184625.rc935174465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184625#discussion_r935636488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/iaito/default.nix b/pkgs/tools/security/iaito/default.nix
> @@ -48,14 +56,15 @@ stdenv.mkDerivation rec {
> [...]
>      '';
> -    homepage = "https://github.com/radareorg/iaito";
> +    homepage = "https://rada.re/n/iaito.html";
>      changelog = "https://github.com/radareorg/iaito/releases/tag/${src.rev}";
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ azahi ];
> +    platforms = platforms.linux;
>    };

Its alright to do this in one commit. If it would have beeen done in multiple it might even be squash merged.
