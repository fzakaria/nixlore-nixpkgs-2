From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starruler2: init at 2022-08-30
Date: Mon, 11 Sep 2023 12:45:25 +0000
Message-ID: <242480.c1713806855@nixpkgs.nixlore.dev>
In-Reply-To: <242480@nixpkgs.nixlore.dev>
References: <242480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242480#issuecomment-1713806855
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TheBrainScrambler The game staying black is likely because of the symlinks. I had the same issue when using `buildEnv`. The symlink issue is baked into Angelscript, the scripting language the game uses for modding. For security, it does not allow accessing files outside particular directories. The game itself is implemented as a mod, so if those files are behind symlinks, the Angelscript engine will refuse to load the game.

As for the formatting differences, my files were formatted with [Alejandra](https://github.com/kamadorueda/alejandra). I have no personal preference, but I am inclined to trust the experts who developed the Alejandra style-guide. I prefer to keep it unless there is a good reason not to.
