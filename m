From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlauncher: init at 2.839
Date: Sat, 01 Jan 2022 13:08:27 +0000
Message-ID: <152744.rc777108386@nixpkgs.nixlore.dev>
In-Reply-To: <152744.patch.ed4ece3f4437@nixpkgs.nixlore.dev>
References: <152744@nixpkgs.nixlore.dev> <152744.patch.ed4ece3f4437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152744#discussion_r777108386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tlauncher/default.nix b/pkgs/games/tlauncher/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    exec = "tlauncher";
> +    # icon = "tlauncher"; # TODO: add icon
> +    comment = "Minecraft launcher";
> +    desktopName = "TLauncher";
> +    categories = "Game;";
> +  };
> +in stdenvNoCC.mkDerivation {
> +  pname = "tlauncher";

```suggestion
  pname = "tlauncher-wrapper";
```
