From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg_5: 5.0.1 -> 5.1
Date: Sat, 23 Jul 2022 15:12:44 +0000
Message-ID: <182510.c1193140688@nixpkgs.nixlore.dev>
In-Reply-To: <182510@nixpkgs.nixlore.dev>
References: <182510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182510#issuecomment-1193140688
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think we'll just have to delete the line https://github.com/FFmpeg/FFmpeg/blob/77b529fbd228fe30a870e3157f051885b436ad92/tests/Makefile#L201 in `postPatch` for now, will open an issue upstream. Looks like they've just missed this one in their mechanism that skips certain tests if `SAMPLES` isn't specified.
