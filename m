From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.thumbnail: init at unstable-2020-01-16
Date: Wed, 10 Mar 2021 19:08:27 +0000
Message-ID: <115800.rc591795276@nixpkgs.nixlore.dev>
In-Reply-To: <115800.patch.6fe976fde218@nixpkgs.nixlore.dev>
References: <115800@nixpkgs.nixlore.dev> <115800.patch.6fe976fde218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115800#discussion_r591795276
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/thumbnail.nix b/pkgs/applications/video/mpv/scripts/thumbnail.nix
> @@ -0,0 +1,37 @@
> [...]
> +  '';
> +
> +  passthru.scriptName = "mpv_thumbnail_script_{client_osc,server}.lua";
> +
> +  meta = with lib; {
> +    description = "A lua script to show preview thumbnails in mpv's OSC seekbar";
> +    homepage = "https://github.com/theamm/mpv_thumbnail_script";
> +    license = licenses.gpl3;

gpl3Only or gpl3Plus?
