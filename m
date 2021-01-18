From: "NomisIV" <NomisIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gruvbox-dark-gtk: init at 1.0.1, gruvbox-dark-icons-gtk: init at 1.0.0
Date: Mon, 18 Jan 2021 18:53:44 +0000
Message-ID: <109585.rc559749291@nixpkgs.nixlore.dev>
In-Reply-To: <109585.rc559101482@nixpkgs.nixlore.dev>
References: <109585@nixpkgs.nixlore.dev> <109585.rc559101482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109585#discussion_r559749291
X-GitHub-Login: NomisIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix b/pkgs/data/icons/gruvbox-dark-icons-gtk/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  '';
> +
> +  dontDropIconThemeCache = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Gruvbox icons for GTK based desktop environments";
> +    homepage = "https://github.com/jmattheis/gruvbox-dark-gtk";
> +    license = licenses.gpl3;

gpl3Only, I think? Is licenses.gpl3 is deprecated, or is licenses.gpl3Olny simply preferred?
Link: https://github.com/jmattheis/gruvbox-dark-gtk/blob/master/LICENSE
