From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runelite: 2.0.0 -> 2.1.5
Date: Wed, 26 May 2021 01:10:25 +0000
Message-ID: <124427.rc639333656@nixpkgs.nixlore.dev>
In-Reply-To: <124427.patch.0ea6b9ba2960@nixpkgs.nixlore.dev>
References: <124427@nixpkgs.nixlore.dev> <124427.patch.0ea6b9ba2960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124427#discussion_r639333656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/runelite/default.nix b/pkgs/games/runelite/default.nix
> @@ -1,53 +1,65 @@
> [...]
> +  jar = pkgs.fetchurl {
>      url = "https://github.com/runelite/launcher/releases/download/${version}/RuneLite.jar";
> -    sha256 = "0q0x8g43ggkvp5fgnymgygx59xfhnyyrhpi6ha333gqg97rr0rvw";
> +    sha256 = "4BX188QIjIFTxng2ktqlKn7AqQ9tdBcKWmgOj/5yd10=";
>    };
>  
> -  icon = fetchurl {
> +  icon = pkgs.fetchurl {

```suggestion
  icon = fetchurl {
```
