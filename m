From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio-plugins.droidcam-obs: init at 1.6.1
Date: Tue, 03 Jan 2023 16:47:42 +0000
Message-ID: <201295.rc1060767404@nixpkgs.nixlore.dev>
In-Reply-To: <201295.patch.1ccd088796a6@nixpkgs.nixlore.dev>
References: <201295@nixpkgs.nixlore.dev> <201295.patch.1ccd088796a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201295#discussion_r1060767404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix b/pkgs/applications/video/obs-studio/plugins/droidcam-obs/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    "IMOBILEDEV_DIR=${libimobiledevice}"
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p $out/share/obs/obs-plugins/droidcam-obs
> +    mkdir -p $out/lib/obs-plugins
> +    cp build/droidcam-obs.so $out/lib/obs-plugins
> +    cp build/droidcam-obs.so $out/share/obs/obs-plugins/droidcam-obs

Please use symlinks instead
