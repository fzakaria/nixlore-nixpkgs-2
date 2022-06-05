From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anime-downloader: init at 5.0.14
Date: Sun, 05 Jun 2022 13:49:04 +0000
Message-ID: <176331.rc889694967@nixpkgs.nixlore.dev>
In-Reply-To: <176331.rc889693126@nixpkgs.nixlore.dev>
References: <176331@nixpkgs.nixlore.dev> <176331.rc889693126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176331#discussion_r889694967
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/anime-downloader/default.nix b/pkgs/applications/video/anime-downloader/default.nix
> @@ -0,0 +1,60 @@
> +{ lib, python3Packages, aria2, mpv, nodejs }:
> +with python3Packages;
> +let
> +  pySmartDL = buildPythonPackage rec {

> ` results/anime-downloader/bin/anime gui` doesn't start but taht wouldnt be blocking.
> 
> I've first tried
> 
> ```
> results/anime-downloader/bin/anime watch -n
> anime: anime-downloader 5.0.9
> Enter a anime name or url: spy family
> ```
> 
> which blocked then I've tried the example from the tutorial https://anime-downlader.readthedocs.io/en/latest/usage/watch.html#anime-watch-new but for me it looks stuck again
> 
> ```
> results/anime-downloader/bin/anime watch 'code geass' -n
> anime: anime-downloader 5.0.9
> ```
> 
> I wonder if it's due to packaging or a bug in the program ?

This is my config file as an example: https://pastebin.com/raw/A5dqcsK1 (I had trouble with the default provider too)
