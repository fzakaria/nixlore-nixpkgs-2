From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmtoy: unstable-2022-12-23 -> unstable-2023-04-18
Date: Wed, 26 Apr 2023 12:35:16 +0000
Message-ID: <227539.c1523345325@nixpkgs.nixlore.dev>
In-Reply-To: <227539@nixpkgs.nixlore.dev>
References: <227539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227539#issuecomment-1523345325
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gave this a shot, hit some problems.

- lib{tfi,opm,ins,y12} are straight-forward
- libdmpfile requires some patching due to some files getting lost in the split
- libyamahasysex looks very WIP, not even a Makefile yet
- libfmvoice & vgm2x repos are basically empty still

Opting to let this rest and wait for upstream to (hopefully) finish the splitting.
