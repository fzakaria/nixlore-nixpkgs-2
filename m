From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sublime-music: init at 0.11.0
Date: Sat, 25 Jul 2020 19:21:54 +0000
Message-ID: <93817.rc460435794@nixpkgs.nixlore.dev>
In-Reply-To: <93817.patch.ddcb7637bd5c@nixpkgs.nixlore.dev>
References: <93817@nixpkgs.nixlore.dev> <93817.patch.ddcb7637bd5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93817#discussion_r460435794
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sublime-music/default.nix b/pkgs/applications/audio/sublime-music/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  ;
> +
> +  # hook for gobject-introspection doesn't like strictDeps
> +  # https://github.com/NixOS/nixpkgs/issues/56943
> +  strictDeps = false;
> +
> +  meta = with lib; {
> +    description = "Sublime Music is a GTK3 Subsonic/Airsonic/Revel/Gonic/Navidrome/*sonic client for the Linux Desktop.";

Looks good, just one last nit: https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
