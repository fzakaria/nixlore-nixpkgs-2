From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sublime-music: init at 0.11.0
Date: Sat, 25 Jul 2020 13:44:29 +0000
Message-ID: <93817.rc460406315@nixpkgs.nixlore.dev>
In-Reply-To: <93817.patch.ddcb7637bd5c@nixpkgs.nixlore.dev>
References: <93817@nixpkgs.nixlore.dev> <93817.patch.ddcb7637bd5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93817#discussion_r460406315
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sublime-music/default.nix b/pkgs/applications/audio/sublime-music/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ;
> +
> +  strictDeps = false;
> +
> +  meta = with lib; {
> +    description = "Sublime Music is a GTK3 Subsonic/Airsonic/Revel/Gonic/Navidrome/*sonic client for the Linux Desktop.";
> +    homepage = "https://sublimemusic.app/";
> +    license = licenses.gpl3;

https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206
