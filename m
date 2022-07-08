From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-trimmer: init at 0.7.1
Date: Fri, 08 Jul 2022 01:36:53 +0000
Message-ID: <179817.rc916393176@nixpkgs.nixlore.dev>
In-Reply-To: <179817.patch.a9bb87ab34b4@nixpkgs.nixlore.dev>
References: <179817@nixpkgs.nixlore.dev> <179817.patch.a9bb87ab34b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179817#discussion_r916393176
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/video-trimmer/default.nix b/pkgs/applications/video/video-trimmer/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    meson
> +    ninja
> +    pkg-config
> +    blueprint-compiler
> +    wrapGAppsHook4
> +    appstream-glib
> +    desktop-file-utils
> +    # For postinstall script

Unneeded comment.
