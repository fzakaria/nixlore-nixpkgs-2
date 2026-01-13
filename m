From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 13:32:47 +0000
Message-ID: <216245.rc2686452764@nixpkgs.nixlore.dev>
In-Reply-To: <216245.rc2681317586@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.rc2681317586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2686452764
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/howdy/fix-gtk-py-path.patch b/pkgs/by-name/ho/howdy/fix-gtk-py-path.patch
> @@ -0,0 +1,14 @@
> [...]
> ++++ a/howdy-gtk/meson.build
> +@@ -24,9 +24,7 @@
> +     'src/window.py'
> + )
> +
> +-py = import('python').find_installation(
> +-    # modules: ['gi', 'elevate']
> +-)

~~Seems like it's no longer needed. Will remove it and close the PR.~~

Nevermind, my testing was wrong.
