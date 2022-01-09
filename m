From: "muscaln" <muscaln@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 1.0.4
Date: Sun, 09 Jan 2022 09:12:49 +0000
Message-ID: <154051.rc780753953@nixpkgs.nixlore.dev>
In-Reply-To: <154051.patch.f4ef264724d8@nixpkgs.nixlore.dev>
References: <154051@nixpkgs.nixlore.dev> <154051.patch.f4ef264724d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154051#discussion_r780753953
X-GitHub-Login: muscaln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/polymc/default.nix b/pkgs/games/polymc/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +      comment = "Free, open source launcher and instance manager for Minecraft.";
> +      icon = "launcher";
> +      exec = "polymc";
> +      categories = "Game";
> +      terminal = "false";
> +    })
> +  ];
> +

```suggestion

dontWrapQtApps = true;

```
