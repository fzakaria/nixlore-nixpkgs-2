From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: init at 2.2.8
Date: Tue, 16 Mar 2021 22:45:37 +0000
Message-ID: <105087.r613786001@nixpkgs.nixlore.dev>
In-Reply-To: <105087@nixpkgs.nixlore.dev>
References: <105087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105087#pullrequestreview-613786001
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
$ srb2 
Compiled for SDL version: 2.0.14
Linked with SDL version: 2.0.14
Setting up SRB2...


Sonic Robo Blast 2
Copyright (C) 1998-2020 by Sonic Team Junior

This program comes with ABSOLUTELY NO WARRANTY.

This is free software, and you are welcome to redistribute it
and/or modify it under the terms of the GNU General Public License
as published by the Free Software Foundation; either version 2 of
the License, or (at your option) any later version.
See the 'LICENSE.txt' file for details.

Sonic the Hedgehog and related characters are trademarks of SEGA.
We do not claim ownership of SEGA's intellectual property used
in this program.

M_StartupLocale...
Looking for WADs in: SRB2WADDIR,.,/usr/local/share/games/SRB2,/usr/local/games/SRB2,/usr/share/games/SRB2,/usr/games/SRB2,HOME, in:/usr/local/games, in:/usr/games, in:/usr/local

I_Error(): srb2.pk3 not found! Expected in /home/mcgibbon/.cache/nixpkgs-review/pr-105087, ss file: /home/mcgibbon/.cache/nixpkgs-review/pr-105087/srb2.pk3

I_ShutdownGraphics(): graphics never started
I_ShutdownSystem(): end of logstream.
Shutdown tty console
```

Doesn't seem to boot on my machine (x86_64-linux)
