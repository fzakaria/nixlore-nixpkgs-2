From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tangram: 1.3.2 -> 1.4.2
Date: Thu, 29 Dec 2022 22:27:28 +0000
Message-ID: <208293.rc1059171526@nixpkgs.nixlore.dev>
In-Reply-To: <208293.patch.5e58806ad0ba@nixpkgs.nixlore.dev>
References: <208293@nixpkgs.nixlore.dev> <208293.patch.5e58806ad0ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208293#discussion_r1059171526
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/tangram/default.nix b/pkgs/applications/networking/instant-messengers/tangram/default.nix
> @@ -1,22 +1,37 @@
> [...]
> +  gtk4,
> +  hicolor-icon-theme,
> +  meson,
> +  ninja,
> +  pkg-config,
> +  python3,
> +  webkitgtk,
> +  wrapGAppsHook,

Removed `gtk3`. Added `gtk4`, `glib-networking` (see https://github.com/NixOS/nixpkgs/pull/143806).
