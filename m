From: "blueOkiris" <blueOkiris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Fightcade
Date: Mon, 29 Jul 2024 04:37:35 +0000
Message-ID: <253698.c2254927667@nixpkgs.nixlore.dev>
In-Reply-To: <253698@nixpkgs.nixlore.dev>
References: <253698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253698#issuecomment-2254927667
X-GitHub-Login: blueOkiris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it working manually. I had to launch nix-shell, put the auto-download jsons in emulator/, a la [the guide](https://fightcade.guide/), soft link wine: `sudo ln -s /run/current-system/sw/bin/wine /usr/bin/wine`, then run with  custom wine prefix: `WINEARCH=win64 WINEPREFIX=$(pwd)/.wine ./Fightcade2.sh`
