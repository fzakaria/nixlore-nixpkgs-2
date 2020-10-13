From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayst: init at 2020-10-12
Date: Tue, 13 Oct 2020 17:02:34 +0000
Message-ID: <100374.rc504117820@nixpkgs.nixlore.dev>
In-Reply-To: <100374.patch.31cd7cfbd166@nixpkgs.nixlore.dev>
References: <100374@nixpkgs.nixlore.dev> <100374.patch.31cd7cfbd166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100374#discussion_r504117820
X-GitHub-Login: justinlovinger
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

It doesn't look like `nixosTests` is used.
