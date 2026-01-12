From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Mon, 12 Jan 2026 08:46:54 +0000
Message-ID: <216245.rc2681317586@nixpkgs.nixlore.dev>
In-Reply-To: <216245.r3649619690@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.r3649619690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2681317586
X-GitHub-Login: doronbehar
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

Could you explain why this won't work with your Python?
