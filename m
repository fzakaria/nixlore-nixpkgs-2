From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ajour: init at 0.6.3
Date: Sun, 10 Jan 2021 23:42:06 +0000
Message-ID: <108738.rc554641300@nixpkgs.nixlore.dev>
In-Reply-To: <108738.rc553717677@nixpkgs.nixlore.dev>
References: <108738@nixpkgs.nixlore.dev> <108738.rc553717677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108738#discussion_r554641300
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/ajour/default.nix b/pkgs/tools/games/ajour/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +}:
> +
> +let
> +  rpathLibs = [
> +    libxkbcommon
> +    vulkan-loader
> +    wayland
> +  ];

I indeed only tested this on wayland at this point. Thanks for coming up with the list for X11.
