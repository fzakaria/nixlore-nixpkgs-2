From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Thu, 10 Aug 2023 19:11:29 +0000
Message-ID: <239450.c1673767400@nixpkgs.nixlore.dev>
In-Reply-To: <239450@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1673767400
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are other programs, that require much more setup.
> 
> Those do **not** have such a "`longDescription`". In my opinion this should not block the merge.
> 
> Also, there is no such thing for eg. `openmw` which also requires original game data.
openmw will ask you for the location of the assets if you don't provide those, with nice GUI menus and all, so it's not a problem if you don't explain how to install assets because openmw will tell you. fallout1-ce on the other hand will just crash with a cryptic error, so here an explanation would be needed.

> In my opinion, people who want to use this software usually know in advance that they need the original game data, and if we want to provide helpers for setting everything up, we can provide them in another PR. This details should not block this PR to get the package in.

I agree and disagree. It maybe shouldn't block the PR, but it would be a good idea to give an explanation. I disagree that people usually know in advance that they need the assets because when you just search for games in the nixpkgs, games that you don't know, then you don't know if they need assets or not.

> This extra PR could provide a wrapper and/or a module.

As said above I would go for something simple that cd into ~/.local/share/fallout1-ce and gives an explanation telling you to put assets there. For people who don't want that there would still be the unwrapped version.
