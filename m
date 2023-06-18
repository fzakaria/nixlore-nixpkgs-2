From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blueprint-compiler: 0.6.0 -> 0.8.1
Date: Sun, 18 Jun 2023 20:04:31 +0000
Message-ID: <238303.rc1233369774@nixpkgs.nixlore.dev>
In-Reply-To: <238303.rc1233362685@nixpkgs.nixlore.dev>
References: <238303@nixpkgs.nixlore.dev> <238303.rc1233362685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238303#discussion_r1233369774
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/blueprint/default.nix b/pkgs/development/compilers/blueprint/default.nix
> @@ -51,6 +81,5 @@ stdenv.mkDerivation (finalAttrs: {
>      homepage = "https://gitlab.gnome.org/jwestman/blueprint-compiler";
>      license = licenses.lgpl3Plus;
>      maintainers = with maintainers; [ benediktbroich ranfdev ];
> -    platforms = platforms.unix;

Omitting it does not mean `platforms.all`, though. And that is really impossible to test anyway.
