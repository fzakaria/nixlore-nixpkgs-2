From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.mpvacious: init at 0.12
Date: Sat, 16 Jan 2021 16:21:29 +0000
Message-ID: <109545.rc558948805@nixpkgs.nixlore.dev>
In-Reply-To: <109545.patch.6960160acb50@nixpkgs.nixlore.dev>
References: <109545@nixpkgs.nixlore.dev> <109545.patch.6960160acb50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109545#discussion_r558948805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpvacious.nix b/pkgs/applications/video/mpv/scripts/mpvacious.nix
> @@ -0,0 +1,33 @@
> [...]
> +  '';
> +
> +  passthru.scriptName = "subs2srs.lua";
> +
> +  meta = with lib; {
> +    description = "Adds mpv keybindings to create Anki cards from movies and TV shows";
> +    homepage = "https://github.com/Ajatt-Tools/mpvacious";
> +    license = licenses.gpl3;

Plus or Only?
