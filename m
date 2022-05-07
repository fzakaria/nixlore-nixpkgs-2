From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monkeys-audio: Fix compilation using an older version of gcc
Date: Sat, 07 May 2022 16:20:32 +0000
Message-ID: <171682.c1120235772@nixpkgs.nixlore.dev>
In-Reply-To: <171682@nixpkgs.nixlore.dev>
References: <171682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171682#issuecomment-1120235772
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. The tarball seems to have been moved from https://deb-multimedia.org/pool/main/m/monkeys-audio/ to https://deb-multimedia.org/pool/main/m/monkeys-audio-old/ so you're probably pulling an old store copy you had on your machine.
2. Unless I'm mixing things up, it should be ``lib.licenses.unfree``: https://en.wikipedia.org/wiki/Monkey%27s_Audio https://monkeysaudio.com/license.html
