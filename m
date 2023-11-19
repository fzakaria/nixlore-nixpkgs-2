From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Sun, 19 Nov 2023 17:41:06 +0000
Message-ID: <238392.c1817927398@nixpkgs.nixlore.dev>
In-Reply-To: <238392@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#issuecomment-1817927398
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice, `ensureNewerSourcesForZipFilesHook` works, thanks ! Another ugly patch eliminated. I've only tested xash3d-valve though, but I don't see why it would fail on the other games.
I'm building with `NIXPKGS_ALLOW_UNFREE=1 nix-build /path/to/my/nixpkgs -A xash3dGames.xash3d-valve` where /path/to/my/nixpkgs is where I have my fork of nixpkgs, which has among other things the nix files for xash3d.
