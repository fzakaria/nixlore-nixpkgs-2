From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iaito: 5.7.0 -> 5.7.2
Date: Tue, 02 Aug 2022 06:46:17 +0000
Message-ID: <184625.rc935174465@nixpkgs.nixlore.dev>
In-Reply-To: <184625.patch.cf885915b321@nixpkgs.nixlore.dev>
References: <184625@nixpkgs.nixlore.dev> <184625.patch.cf885915b321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184625#discussion_r935174465
X-GitHub-Login: winterqt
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

Could these changes be broken up into separate commits? (Maybe something like `iaito: update meta` or `iaito: update description and homepage` and `iaito: add platforms` or similar?)

Also: why the description change so soon? Originally I thought this was leftover from the r2 Cutter days but this package is new. Is this new one from upstream or something? Ditto on the homepage -- was that not a thing when you made the package originally, or did you just not know that it existed?
