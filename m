From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ajour: init at 0.6.3
Date: Mon, 25 Jan 2021 14:53:23 +0000
Message-ID: <108738.rc563783628@nixpkgs.nixlore.dev>
In-Reply-To: <108738.patch.0ffffcc5da73@nixpkgs.nixlore.dev>
References: <108738@nixpkgs.nixlore.dev> <108738.patch.0ffffcc5da73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108738#discussion_r563783628
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/ajour/default.nix b/pkgs/tools/games/ajour/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +, cmake
> +, makeWrapper
> +, pkg-config
> +, python3
> +, expat
> +, freetype
> +, gnome3
> +, plasma5Packages

Please don't input plasma5Packages. It should be inherit from all-packages.
