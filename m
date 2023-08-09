From: "aprilthepink" <aprilthepink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] minosoft: init at 7ba4569
Date: Wed, 09 Aug 2023 15:44:07 +0000
Message-ID: <244566.rc1288757873@nixpkgs.nixlore.dev>
In-Reply-To: <244566.rc1284780510@nixpkgs.nixlore.dev>
References: <244566@nixpkgs.nixlore.dev> <244566.rc1284780510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244566#discussion_r1288757873
X-GitHub-Login: aprilthepink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minosoft/default.nix b/pkgs/games/minosoft/default.nix
> @@ -0,0 +1,101 @@
> [...]
> +, libpulseaudio
> +, makeDesktopItem
> +, copyDesktopItems
> +}:
> +
> +let
> +  pname = "minosoft";
> +  version = "7ba4569"; # there are no tags yet, so lets version this using tags for now

will do
