From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armcord: 3.2.1 -> 3.2.3
Date: Tue, 15 Aug 2023 01:57:34 +0000
Message-ID: <249094.rc1294116659@nixpkgs.nixlore.dev>
In-Reply-To: <249094.patch.810ec794359b@nixpkgs.nixlore.dev>
References: <249094@nixpkgs.nixlore.dev> <249094.patch.810ec794359b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249094#discussion_r1294116659
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/armcord/default.nix b/pkgs/applications/networking/instant-messengers/armcord/default.nix
> @@ -131,7 +131,7 @@ stdenv.mkDerivation rec {
>  
>    meta = with lib; {
>      description = "Lightweight, alternative desktop client for Discord";
> -    homepage = "https://github.com/ArmCord/ArmCord";
> +    homepage = "https://armcord.app";

```suggestion
    homepage = "https://armcord.app";
    downloadPage = "https://github.com/ArmCord/ArmCord";
```
> I was curious if there was another meta attribute for this. Feel like it's nicer to have the actual source code link instead of a front facing website.

You may want to add `meta.downloadPage`.
