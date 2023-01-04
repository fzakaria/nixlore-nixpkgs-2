From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot_4: 4.0-beta3 -> 4.0-beta10
Date: Wed, 04 Jan 2023 15:34:15 +0000
Message-ID: <208160.rc1061608811@nixpkgs.nixlore.dev>
In-Reply-To: <208160.patch.24a71f566b13@nixpkgs.nixlore.dev>
References: <208160@nixpkgs.nixlore.dev> <208160.patch.24a71f566b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208160#discussion_r1061608811
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/4/xfixes.patch b/pkgs/development/tools/godot/4/xfixes.patch
> @@ -1,12 +1,12 @@
> [...]
> -         env.ParseConfig("pkg-config xrender --cflags --libs")
> -         env.ParseConfig("pkg-config xi --cflags --libs")
> -+        env.ParseConfig("pkg-config xfixes --cflags --libs")
> +@@ -192,6 +192,7 @@ def configure(env: "Environment"):
> +         env.ParseConfig("pkg-config xrandr --cflags")
> +         env.ParseConfig("pkg-config xrender --cflags")
> +         env.ParseConfig("pkg-config xi --cflags")
> ++        env.ParseConfig("pkg-config xfixes --cflags")

I wonder why upstream doesn't have this. I'm pretty sure they also depend on xfixes don't they?
