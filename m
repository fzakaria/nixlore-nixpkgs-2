From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] serioussam: init at 1.10.6b
Date: Mon, 04 Dec 2023 17:52:10 +0000
Message-ID: <249156.c1839169391@nixpkgs.nixlore.dev>
In-Reply-To: <249156@nixpkgs.nixlore.dev>
References: <249156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249156#issuecomment-1839169391
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wrote the code for placing files in .local/share/Serious-Engine/serious sam. These files are not copied there by the game. New ones are just being created. [tx00100xt/SeriousSamClassic@0c83418](https://github.com/tx00100xt/SeriousSamClassic/commit/0c8341884992a06910a685b64c44f43e31fe4a0e) When you created the issue. You copied all these files yourself. [tx00100xt/SeriousSamClassic#17 (comment)](https://github.com/tx00100xt/SeriousSamClassic/issues/17#issuecomment-1676443555)

Ah thanks a lot for this, indeed I copied everything, that's why it was working ... I confused myself because I tried before to move my `.local/share/Serious-Engine/serioussam` directory somewhere else, then created a new one with only the files in https://github.com/tx00100xt/serioussamclassic#running-the-game and because it just ran I thought this was indeed how I did. And then when you said that for examples demos would be missing I tested this with my serioussam folder which has all the assets ... Anyway I've tried again with a serioussam that has only the files of https://github.com/tx00100xt/serioussamclassic#running-the-game and indeed the demos are missing. Sorry about this confusion.

> > Since in `meta.longDescription` I'm linking to your README where you list all the required files you just have to update that list of required files.
> 
> Yes, I've done it before. There is an indication in the readme that you need to copy everything. So you can just refer to it. https://github.com/tx00100xt/SeriousSamClassic#install-the-game-in-system-usrbinusrlibusrshare
> 
> > Note: If the game does not find the data on the recommended paths, then it will independently perform a search. Please note that when installing the game on a system, all content of the original game is required (including directories: Controls, Data, Demos, Help, and so on) in directories /usr/share/serioussam(se) or ~/.local/share/Serious-Engine/serioussam(se), depending on the directory you select. You can see a more detailed description in the [Wiki](https://github.com/tx00100xt/SeriousSamClassic/wiki/How-to-building-a-package-for-Debian-or-Ubuntu.md#game-resources).

Ah indeed thanks. I really have a problem with distinguishing a local install from a system install. Will update the `meta.longDescription` with the proper link.

EDIT: done, what do you think of it ? I linked to https://github.com/tx00100xt/SeriousSamClassic/wiki/How-to-building-a-package-for-Debian-or-Ubuntu.md#game-resources
