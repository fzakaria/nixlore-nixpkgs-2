From: "diogox" <diogox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: init at 2.0.0-beta.33
Date: Mon, 07 Mar 2022 10:51:25 +0000
Message-ID: <162947.rc820588991@nixpkgs.nixlore.dev>
In-Reply-To: <162947.patch.6e3286cc6365@nixpkgs.nixlore.dev>
References: <162947@nixpkgs.nixlore.dev> <162947.patch.6e3286cc6365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162947#discussion_r820588991
X-GitHub-Login: diogox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wails/default.nix b/pkgs/development/tools/wails/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +, fetchFromGitHub
> +, pkg-config
> +, makeWrapper
> +, go
> +, gcc
> +, gtk3
> +, webkitgtk
> +, nodejs

And this one to  `nodejs-17_x`, otherwise some newer npm dependencies may not build(?)

At least my preexisting project was having issues with it.
