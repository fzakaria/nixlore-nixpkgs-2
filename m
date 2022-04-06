From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koules: init at 1.4
Date: Wed, 06 Apr 2022 00:52:11 +0000
Message-ID: <108990.rc843373449@nixpkgs.nixlore.dev>
In-Reply-To: <108990.patch.03b659b9b25f@nixpkgs.nixlore.dev>
References: <108990@nixpkgs.nixlore.dev> <108990.patch.03b659b9b25f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108990#discussion_r843373449
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/koules/default.nix b/pkgs/games/koules/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    desktopName = "Koules";
> +    name = "koules";
> +    exec = "xkoules";
> +    icon = "koules";
> +    comment = "Push your enemies away, but stay away from obstacles";
> +    categories = [ "Game" "ArcadeGame" ];
> +  };
> +  debian = fetchzip {

An extra space, please.

And a better name for this, like `debian-extras`.
