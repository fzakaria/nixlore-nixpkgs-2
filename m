From: "abueide" <abueide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Godot 4.0 Package
Date: Sun, 27 Jun 2021 16:00:24 +0000
Message-ID: <128279.rc659342215@nixpkgs.nixlore.dev>
In-Reply-To: <128279.rc659274872@nixpkgs.nixlore.dev>
References: <128279@nixpkgs.nixlore.dev> <128279.rc659274872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128279#discussion_r659342215
X-GitHub-Login: abueide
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

@Mindavi i just updated the patch file in the current godot package. I'm not exactly sure why the patch is needed or if it should be upstreamed.
