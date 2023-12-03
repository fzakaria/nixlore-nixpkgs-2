From: "tx00100xt" <tx00100xt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] serioussam: init at 1.10.6b
Date: Sun, 03 Dec 2023 19:43:44 +0000
Message-ID: <249156.c1837580346@nixpkgs.nixlore.dev>
In-Reply-To: <249156@nixpkgs.nixlore.dev>
References: <249156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249156#issuecomment-1837580346
X-GitHub-Login: tx00100xt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand: looking at the full game files I see DefaultCoop DefaultFragmatch DefaultScorematch DemoCoop and these are also present in `.local/share/Serious-Engine/serioussam`, even though I didn't copy the Scripts folder from the original serioussam. I also have demos (there are 4 demos) and I see the version v1.10 . I also have Control Presets when I am in the "Load Controls" screen (for example "Panther XL"). So what is missing ?
>
I wrote the code for placing files in .local/share/Serious-Engine/serious sam. These files are not copied there by the game. New ones are just being created.
https://github.com/tx00100xt/SeriousSamClassic/commit/0c8341884992a06910a685b64c44f43e31fe4a0e
When you created the issue. You copied all these files yourself.
https://github.com/tx00100xt/SeriousSamClassic/issues/17#issuecomment-1676443555


> Since in `meta.longDescription` I'm linking to your README where you list all the required files you just have to update that list of required files.
>
Yes, I've done it before. There is an indication in the readme that you need to copy everything. So you can just refer to it.
https://github.com/tx00100xt/SeriousSamClassic#install-the-game-in-system-usrbinusrlibusrshare
>Note: If the game does not find the data on the recommended paths, then it will independently perform a search. Please note that when installing the game on a system, all content of the original game is required (including directories: Controls, Data, Demos, Help, and so on) in directories /usr/share/serioussam(se) or ~/.local/share/Serious-Engine/serioussam(se), depending on the directory you select. You can see a more detailed description in the [Wiki](https://github.com/tx00100xt/SeriousSamClassic/wiki/How-to-building-a-package-for-Debian-or-Ubuntu.md#game-resources).
