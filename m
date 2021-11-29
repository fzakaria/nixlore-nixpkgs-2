From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: 1.7.0 -> 1.7.1, init rofi-wayland at 1.7.1-wayland1
Date: Mon, 29 Nov 2021 13:39:34 +0000
Message-ID: <147758.rc758368915@nixpkgs.nixlore.dev>
In-Reply-To: <147758.rc758221201@nixpkgs.nixlore.dev>
References: <147758@nixpkgs.nixlore.dev> <147758.rc758221201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147758#discussion_r758368915
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
> @@ -18,18 +19,22 @@
>  , flex
>  , librsvg
>  , check
> +, waylandSupport ? false, wayland-protocols, wayland

Update: running `git clone --depth=1 git@github.com:NixOS/nixpkgs && nixpkgs-fmt nixpkgs` reformats about half of the files (11639 / 24067), so I guess auto-formatting is not a hard requirement :laughing:
