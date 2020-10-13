From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayst: init at 2020-10-12
Date: Tue, 13 Oct 2020 17:23:27 +0000
Message-ID: <100374.rc504130604@nixpkgs.nixlore.dev>
In-Reply-To: <100374.rc504117820@nixpkgs.nixlore.dev>
References: <100374@nixpkgs.nixlore.dev> <100374.rc504117820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100374#discussion_r504130604
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wayst/default.nix b/pkgs/applications/misc/wayst/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +, libxkbcommon
> +, utf8proc
> +, wayland
> +
> +, libnotify
> +, xdg_utils
> +, makeDesktopItem
> +, nixosTests

Thanks, I forgot to remove this line. I have tests for this package but I didn't consider them meaningful to add to nixpkgs.
