From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kgoldrunner: init at 21.08.0
Date: Wed, 09 Mar 2022 15:37:18 +0000
Message-ID: <138923.rc822784992@nixpkgs.nixlore.dev>
In-Reply-To: <138923.rc822076568@nixpkgs.nixlore.dev>
References: <138923@nixpkgs.nixlore.dev> <138923.rc822076568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138923#discussion_r822784992
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kgoldrunner.nix b/pkgs/applications/kde/kgoldrunner.nix
> @@ -0,0 +1,15 @@
> [...]
> +  nativeBuildInputs = [ extra-cmake-modules ];
> +  buildInputs = [ kio kxmlgui libkdegames ];
> +
> +  meta = with lib; {
> +    homepage = "https://apps.kde.org/kgoldrunner/";
> +    description = "Hunt gold, dodge enemies and solve puzzles";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.linux;

Yes, I think so.
