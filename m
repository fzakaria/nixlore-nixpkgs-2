From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam-tui: init at 0.1.0
Date: Wed, 12 May 2021 11:46:21 +0000
Message-ID: <122699.rc630966731@nixpkgs.nixlore.dev>
In-Reply-To: <122699.patch.7dd35786f375@nixpkgs.nixlore.dev>
References: <122699@nixpkgs.nixlore.dev> <122699.patch.7dd35786f375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122699#discussion_r630966731
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/steam-tui/default.nix b/pkgs/games/steam-tui/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +rustPlatform,
> +steamcmd,
> +fetchFromGitHub,
> +steam-run-native,
> +runtimeShell,
> +withWine ? false,
> +wine
> +}:

```suggestion
{ lib
, rustPlatform
, steamcmd
, fetchFromGitHub
, steam-run-native
, runtimeShell
, withWine ? false
, wine
}:
```
