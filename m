From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vkquake: 1.05.2 -> 1.05.3
Date: Thu, 19 Aug 2021 00:28:40 +0000
Message-ID: <134490.r733454963@nixpkgs.nixlore.dev>
In-Reply-To: <134490@nixpkgs.nixlore.dev>
References: <134490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134490#pullrequestreview-733454963
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change  looks good

Builds, starts

The data files of quake are needed to run it, so i can't test if it works. It does start with this error:

```
[nix-shell:~/.cache/nixpkgs-review/pr-134490]$ vkquake
Command line: /nix/store/4a2ycwsa1mm3mba6lpr3c65anrpirm18-vkquake-1.05.3/bin/vkquake
Found SDL version 2.0.14
Detected 16 CPUs.
Quake 1.09 (c) id Software
GLQuake 1.00 (c) id Software
FitzQuake 0.85 (c) John Fitzgibbons
FitzQuake SDL port (c) SleepwalkR, Baker
QuakeSpasm 0.93.2 (c) Ozkan Sezer, Eric Wasylishen & others
vkQuake 1.05.3 (c) Axel Gneiting & others
Host_Init
Playing shareware version.

ERROR-OUT BEGIN


QUAKE ERROR: W_LoadWadFile: couldn't load gfx.wad

Basedir is: /home/davidak/.cache/nixpkgs-review/pr-134490

Check that this has an id1 subdirectory containing pak0.pak and pak1.pak, or use the -basedir command-line option to specify another directory.
```

Reviewed-by: davidak <davidak@users.noreply.github.com>
