From: "pschmitt" <pschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-freeze-filter: init at 0.3.3
Date: Mon, 28 Aug 2023 12:32:12 +0000
Message-ID: <251613.rc1307364553@nixpkgs.nixlore.dev>
In-Reply-To: <251613.rc1307283272@nixpkgs.nixlore.dev>
References: <251613@nixpkgs.nixlore.dev> <251613.rc1307283272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251613#discussion_r1307364553
X-GitHub-Login: pschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix b/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix
> @@ -0,0 +1,42 @@
> [...]
> +  '';
> +
> +  dontWrapQtApps = true;
> +
> +  meta = with lib; {
> +    description = "Plugin for OBS Studio to freeze a source using a filter";
> +    homepage = "https://github.com/exeldro/obs-freeze-filter";
> +    license = licenses.gpl2;

Done: 1f0e004f2b23f32568370b84046dd99fc1c6c5f4
