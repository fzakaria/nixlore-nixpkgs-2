From: "BenediktBroich" <BenediktBroich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blueprint-compiler: 0.6.0 -> 0.8.1
Date: Sun, 18 Jun 2023 19:27:06 +0000
Message-ID: <238303.rc1233363766@nixpkgs.nixlore.dev>
In-Reply-To: <238303.rc1233362685@nixpkgs.nixlore.dev>
References: <238303@nixpkgs.nixlore.dev> <238303.rc1233362685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238303#discussion_r1233363766
X-GitHub-Login: BenediktBroich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -51,6 +81,5 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://gitlab.gnome.org/jwestman/blueprint-compiler";
>      license = licenses.lgpl3Plus;
>      maintainers = with maintainers; [ benediktbroich ranfdev ];
> -    platforms = platforms.unix;

I wanted to test if it builds on platforms.all.
