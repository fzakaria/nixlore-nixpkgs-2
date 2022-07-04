From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-trimmer: init at 0.7.1
Date: Mon, 04 Jul 2022 01:28:41 +0000
Message-ID: <179817.rc912568734@nixpkgs.nixlore.dev>
In-Reply-To: <179817.rc912523339@nixpkgs.nixlore.dev>
References: <179817@nixpkgs.nixlore.dev> <179817.rc912523339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179817#discussion_r912568734
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/video-trimmer/default.nix b/pkgs/applications/video/video-trimmer/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    gst-plugins-good
> +    gst-plugins-bad
> +    gst-plugins-ugly
> +    gst-libav
> +  ]);
> +
> +  # delete unused postinstall.py line
> +  patchPhase = ''

Yes, it works. and nix log show: 

- Installing /build/source/data/icons/hicolor/scalable/apps/org.gnome.gitlab.YaLTeR.VideoTrimmer.svg to /nix/store/q0d8
- Installing /build/source/data/icons/hicolor/symbolic/apps/org.gnome.gitlab.YaLTeR.VideoTrimmer-symbolic.svg to /nix/store/q0d8
- Installing /build/source/build/data/org.gnome.gitlab.YaLTeR.VideoTrimmer.gschema.xml to /nix/store/q0d8

when i try include `postinstall.py` and compile, it alway failed.
