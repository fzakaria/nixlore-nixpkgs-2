From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imv: 4.1.0 -> 4.2.0
Date: Mon, 04 Jan 2021 15:15:40 +0000
Message-ID: <108309.rc551377376@nixpkgs.nixlore.dev>
In-Reply-To: <108309.rc551350715@nixpkgs.nixlore.dev>
References: <108309@nixpkgs.nixlore.dev> <108309.rc551350715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108309#discussion_r551377376
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/imv/default.nix b/pkgs/applications/graphics/imv/default.nix
> @@ -1,61 +1,116 @@
> [...]
> +, inih
> +, withWindowSystem ? "all"
> +, xorg
> +, libxkbcommon
>  , libGLU
> -, libheif
> +, wayland
> +, withFreeimage ? true

Might make for a bit of ugly asserts, but I think we can rework this into an `backends` parameter.
