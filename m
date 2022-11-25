From: "Miepee" <Miepee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] am2r: init at 29
Date: Fri, 25 Nov 2022 07:45:50 +0000
Message-ID: <186726.c1327119122@nixpkgs.nixlore.dev>
In-Reply-To: <186726@nixpkgs.nixlore.dev>
References: <186726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186726#issuecomment-1327119122
X-GitHub-Login: Miepee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSamus coming from your original PR, a few notes:
- If you (or anyone else) still want to package the AM2RLauncher for nix, feel free to do so, as I've added the option for it to not create AppImages via a compile flag.
- The resuling binaries not running may have to do something with the fact that YoYoGames wrote them a little weird (and the different Multitroid version being compiled differently). They require some environment variables for Mesa in order to run correctly (something that this PR has done)
- If you want to package software for something, it can't hurt to give a small heads up to to project maintainers. We might've been help and prevented you loosing the motivation for it, as well as clear some things up like which License to use.

---
Also, as a more general question, would it make sense to publish both the AM2RLauncher, and the main game as one package, seperately? I feel like it's kinda duplicated effort and can get messy (especially if multiple mods get packaged in there as well), but can also see why someone would not want to download the .NET runtime just to play a small game.
Am also not a nix user so no idea what the community prefers.
