From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-discord: 1.0.0 -> 3.1.0
Date: Sat, 17 Sep 2022 20:19:10 +0000
Message-ID: <186316.rc973624464@nixpkgs.nixlore.dev>
In-Reply-To: <186316.patch.b520a29c117b@nixpkgs.nixlore.dev>
References: <186316@nixpkgs.nixlore.dev> <186316.patch.b520a29c117b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186316#discussion_r973624464
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-appservice-discord/default.nix b/pkgs/servers/matrix-appservice-discord/default.nix
> @@ -11,20 +19,33 @@ let
>  in mkYarnPackage rec {
>    pname = "matrix-appservice-discord";
> 
> -  # when updating, run `./generate.sh <git release tag>`
> -  version = "1.0.0";
> +  # when changing version, make sure to update the local copy of `package.json`

```suggestion
```
Please add an update script instead
