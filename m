From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netease-cloud-music: init at 1.2.1
Date: Sat, 15 Jul 2023 22:02:42 +0000
Message-ID: <243429.rc1264576106@nixpkgs.nixlore.dev>
In-Reply-To: <243429.patch.2337d09366d9@nixpkgs.nixlore.dev>
References: <243429@nixpkgs.nixlore.dev> <243429.patch.2337d09366d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243429#discussion_r1264576106
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/netease-cloud-music/default.nix b/pkgs/applications/audio/netease-cloud-music/default.nix
> @@ -0,0 +1,156 @@
> [...]
> +    libogg
> +    libvorbis
> +    libsndfile
> +    libasyncns
> +    dbus-glib
> +    cups
> +    nspr
> +    gnome2.GConf

GConf is deprecated and we are going to remove it.
