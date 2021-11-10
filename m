From: "Diffumist" <Diffumist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netease-cloud-music-gtk: init at 1.2.2
Date: Wed, 10 Nov 2021 09:17:15 +0000
Message-ID: <145320.rc746391222@nixpkgs.nixlore.dev>
In-Reply-To: <145320.rc746364429@nixpkgs.nixlore.dev>
References: <145320@nixpkgs.nixlore.dev> <145320.rc746364429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145320#discussion_r746391222
X-GitHub-Login: Diffumist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/netease-cloud-music-gtk/default.nix b/pkgs/applications/audio/netease-cloud-music-gtk/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    gst-plugins-bad
> +    gst-plugins-ugly
> +  ]);
> +
> +  postPatch = ''
> +    mkdir -p $out/share/applications
> +    mkdir -p $out/share/icons/hicolor/scalable/apps
> +    cp ${desktopItem} $out/share/applications/netease-cloud-music-gtk.desktop

Thanks, I forgot to use the stuff included in the source code directly.
