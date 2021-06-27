From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Godot 4.0 Package
Date: Sun, 27 Jun 2021 07:07:45 +0000
Message-ID: <128279.rc659274872@nixpkgs.nixlore.dev>
In-Reply-To: <128279.patch.1b1d5826ae83@nixpkgs.nixlore.dev>
References: <128279@nixpkgs.nixlore.dev> <128279.patch.1b1d5826ae83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128279#discussion_r659274872
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot4/pkg_config_additions.patch b/pkgs/development/tools/godot4/pkg_config_additions.patch
> @@ -0,0 +1,30 @@
> [...]
> +--- a/platform/linuxbsd/detect.py
> ++++ b/platform/linuxbsd/detect.py
> +@@ -214,6 +214,9 @@ def configure(env):
> +     env.ParseConfig("pkg-config xrandr --cflags --libs")
> +     env.ParseConfig("pkg-config xrender --cflags --libs")
> +     env.ParseConfig("pkg-config xi --cflags --libs")
> ++    env.ParseConfig("pkg-config xfixes --cflags --libs")
> ++    env.ParseConfig("pkg-config glu --cflags --libs")

Is this also intended for upstreaming? Looks like it could be.
