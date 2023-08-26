From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] obs-studio-plugins.obs-freeze-filter: init at 0.3.3
Date: Sat, 26 Aug 2023 18:09:33 +0000
Message-ID: <251613.rc1306501698@nixpkgs.nixlore.dev>
In-Reply-To: <251613.patch.fc0e6da3781a@nixpkgs.nixlore.dev>
References: <251613@nixpkgs.nixlore.dev> <251613.patch.fc0e6da3781a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251613#discussion_r1306501698
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix b/pkgs/applications/video/obs-studio/plugins/obs-freeze-filter.nix
> @@ -0,0 +1,41 @@
> [...]
> +  dontWrapQtApps = true;
> +
> +  meta = with lib; {
> +    description = "Plugin for OBS Studio to freeze a source using a filter ";
> +    homepage = "https://github.com/exeldro/obs-freeze-filter";
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +  };

Would you like to add yourself as maintainer here?
