From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: The Elder Scrolls IV: Oblivion crashes on startup
Date: Mon, 07 Aug 2023 22:06:23 +0000
Message-ID: <215831.c1668638322@nixpkgs.nixlore.dev>
In-Reply-To: <215831@nixpkgs.nixlore.dev>
References: <215831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215831#issuecomment-1668638322
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reopening because I think it's supposed to launch successfully through `Oblivion.exe`.

By the way, I found out why there were differences in running the game between Bottles and regular terminal: Bottles was setting PWD to the executable location, and I wasn't doing that through the terminal. Stupid games that require you to do this...
(The fun thing is that I was writing a whole issue about the differences between Bottles and terminal, because it affects more games than just Oblivion. Then I found out if was this, sigh...)

(#238991 didn't fix the issue, it only fixes `OblivionLauncher.exe`.)
