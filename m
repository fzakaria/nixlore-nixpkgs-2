From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Wed, 09 Aug 2023 18:45:12 +0000
Message-ID: <238392.c1671952950@nixpkgs.nixlore.dev>
In-Reply-To: <238392@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#issuecomment-1671952950
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took again the opportunity to make some changes:
- Finished incorporating all the suggested changes of your review. Github hit some of them so I missed those ... Didn't incorporate them all though, see comments
- Added some documentation
- Removed exposing the hlsdk of each game. No one cares anyway, it's just a dependency needed by the games.
- Added desktop icons for the games. I didn't test them though so can't say if it really works, but I do see the .desktop file in the game folders.
