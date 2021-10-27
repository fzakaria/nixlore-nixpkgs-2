From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: set pname
Date: Wed, 27 Oct 2021 19:17:37 +0000
Message-ID: <143164.rc737772964@nixpkgs.nixlore.dev>
In-Reply-To: <143164.patch.b2bf70956ae6@nixpkgs.nixlore.dev>
References: <143164@nixpkgs.nixlore.dev> <143164.patch.b2bf70956ae6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143164#discussion_r737772964
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
> @@ -133,9 +133,9 @@ let
>    modDir = factorio-utils.mkModDirDrv mods;
>  
>    base = with actual; {
> -    name = "factorio-${releaseType}-${version}";
> +    pname = "factorio-${releaseType}";

```suggestion
```
