From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: remove worldofpeace from meta.maintainers
Date: Wed, 05 May 2021 11:19:29 +0000
Message-ID: <121780.rc626478417@nixpkgs.nixlore.dev>
In-Reply-To: <121780.rc626439402@nixpkgs.nixlore.dev>
References: <121780@nixpkgs.nixlore.dev> <121780.rc626439402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121780#discussion_r626478417
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/notejot/default.nix b/pkgs/applications/misc/notejot/default.nix
> @@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
>      description = "Stupidly-simple sticky notes applet";
>      homepage = "https://github.com/lainsce/notejot";
>      license = licenses.gpl2Plus;
> -    maintainers = with maintainers; [ worldofpeace ];
> +    maintainers = with maintainers; [ ];

Not particularly if you have experience with `c`, `gtk+`, and `gnome`.
