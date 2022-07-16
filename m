From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warpd: init at 1.3.2
Date: Sat, 16 Jul 2022 10:17:20 +0000
Message-ID: <181300.rc922662244@nixpkgs.nixlore.dev>
In-Reply-To: <181300.rc922537760@nixpkgs.nixlore.dev>
References: <181300@nixpkgs.nixlore.dev> <181300.rc922537760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181300#discussion_r922662244
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/warpd/default.nix b/pkgs/applications/misc/warpd/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +, libXi
> +, libXinerama
> +, libXft
> +, libXfixes
> +, libXtst
> +, libX11
> +, libXext
> +, waylandSupport ? false, cairo, libxkbcommon, wayland

Alright, fair enough.
