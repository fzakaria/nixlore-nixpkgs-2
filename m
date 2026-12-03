From: "SPFabGerman" <SPFabGerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] am2r: init at 29
Date: Thu, 03 Dec 2026 19:11:21 +0000
Message-ID: <186726.c7389286269@nixpkgs.nixlore.dev>
In-Reply-To: <186726@nixpkgs.nixlore.dev>
References: <186726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186726#issuecomment-7389286269
X-GitHub-Login: SPFabGerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I know this is really stale, but in case someone else wants to play the game and also comes across this PR, I wanted to say that I made a more up-to-date flake for AM2R [here](https://github.com/SPFabGerman/AM2R-on-Nix). I think it works really well, but is a bit more limited than this PR here. I used an FHS environment and setup the linker library path to use the libraries that are already provided by the Autopatcher, as this gave me a more stable experience than linking against the Nixpkgs libraries. (I had some issues with great lag in some areas. No idea why, though.) The flake builds the game directly and does not rely on AM2RLauncher, so there is currently no mod support. But it shouldn't be too hard to add, if someone wants it.
