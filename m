From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fallout-ce: init at 1.0.0
Date: Tue, 11 Jul 2023 16:28:47 +0000
Message-ID: <239450.c1631133232@nixpkgs.nixlore.dev>
In-Reply-To: <239450@nixpkgs.nixlore.dev>
References: <239450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239450#issuecomment-1631133232
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about:

"`fallout-ce` is a community re-implmentation of the Fallout game engine, it does not include the necessary game data to run the game. To use `fallout-ce`, you must first obtain a copy of Fallout (available from e.g. Steam, GoG, or the Internet Archive). Depending on the version you acquire, some files may need to be renamed (in a case sensitive manner), or alternatively the `fallout.cfg` file updated to match. The game will not start if it cannot find the files it expects. By default the files `master.dat`, `critter.dat` and the `data` directory are all expected to be lowercase. For full details refer to the project's installation guide: https://github.com/alexbatalov/fallout1-ce#configuration"
