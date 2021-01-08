From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ajour: init at 0.6.3
Date: Fri, 08 Jan 2021 03:11:23 +0000
Message-ID: <108738.rc553717095@nixpkgs.nixlore.dev>
In-Reply-To: <108738.patch.0ffffcc5da73@nixpkgs.nixlore.dev>
References: <108738@nixpkgs.nixlore.dev> <108738.patch.0ffffcc5da73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108738#discussion_r553717095
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/ajour/default.nix b/pkgs/tools/games/ajour/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +, openssl
> +, libxkbcommon
> +, vulkan-headers
> +, vulkan-loader
> +, wayland
> +, x11
> +, xorg
> +, python3

personal preference nitpick: input order should roughly reflect usage order
