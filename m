From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dosbox: use desktopItems machinery; munt: 2.5.0 -> 2.5.3
Date: Tue, 01 Feb 2022 13:25:45 +0000
Message-ID: <157633.c1026841287@nixpkgs.nixlore.dev>
In-Reply-To: <157633@nixpkgs.nixlore.dev>
References: <157633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157633#issuecomment-1026841287
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All subprojects have their own versions and the subproject releases don't always have the latest code for all the other projects.

For example, this "bump" from `munt_2_5_0` to `libmt32emu_2_5_3` has

- upgraded mt32emu from 2.5.1 (not 2.5.0!) -> 2.5.3
- downgraded the internal munt version from 2.5.0 -> 2.4.0
- downgraded mt32emu_qt from 1.9.0 -> 1.8.0 + WIP changes
- downgraded mt32emu_win32drv from 1.7.0 -> 1.6.0 (we don't build this but that's besides the point)

https://github.com/munt/munt/compare/munt_2_5_0..libmt32emu_2_5_3
