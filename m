From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlauncher: init at 2.839
Date: Sat, 01 Jan 2022 13:08:47 +0000
Message-ID: <152744.rc777108402@nixpkgs.nixlore.dev>
In-Reply-To: <152744.patch.ed4ece3f4437@nixpkgs.nixlore.dev>
References: <152744@nixpkgs.nixlore.dev> <152744.patch.ed4ece3f4437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152744#discussion_r777108402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/tlauncher/default.nix b/pkgs/games/tlauncher/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +, fetchzip
> +, copyDesktopItems
> +, makeDesktopItem
> +}:
> +let
> +  version = "2.839";
> +  src = stdenvNoCC.mkDerivation {
> +    name = "tlauncher-${version}.jar";

```suggestion
    pname = "tlauncher";
    inherit version;
```
