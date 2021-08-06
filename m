From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] terraria-server: update source URL
Date: Fri, 06 Aug 2021 06:13:09 +0000
Message-ID: <132855.rc683973984@nixpkgs.nixlore.dev>
In-Reply-To: <132855.patch.c2a3c1f34d6e@nixpkgs.nixlore.dev>
References: <132855@nixpkgs.nixlore.dev> <132855.patch.c2a3c1f34d6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132855#discussion_r683973984
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/terraria-server/default.nix b/pkgs/games/terraria-server/default.nix
> @@ -6,25 +6,29 @@ stdenv.mkDerivation rec {
> [...]
>    meta = with lib; {
>      homepage = "https://terraria.org";
> -    description =
> -      "Dedicated server for Terraria, a 2D action-adventure sandbox";
> +    description = "Dedicated server for Terraria, a 2D action-adventure sandbox";
>      platforms = [ "x86_64-linux" ];
>      license = licenses.unfree;
> +    maintainers = with maintainers; [ ncfavier ];

maintainer was not backported:

```suggestion
```
