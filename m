From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: init at 3.1.42
Date: Wed, 03 May 2023 22:26:41 +0000
Message-ID: <229551.rc1184358579@nixpkgs.nixlore.dev>
In-Reply-To: <229551.patch.d5ee2c96ec7d@nixpkgs.nixlore.dev>
References: <229551@nixpkgs.nixlore.dev> <229551.patch.d5ee2c96ec7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229551#discussion_r1184358579
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/r2modman/default.nix b/pkgs/games/r2modman/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +      exec = "${execName}";
> +      icon = "${placeholder "out"}/icon.png";
> +      desktopName = "r2modman";
> +      comment = meta.description;
> +      categories = [ "Game" ];
> +      keywords = [ "launcher" "mod manager" "thunderstore" ];
> +    })
> +  ];

Don't you need the `copyDesktopItems` hook in `nativeBuildInputs` for this to do anything?
