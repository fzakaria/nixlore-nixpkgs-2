From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] kodi: addon updates
Date: Sat, 26 Nov 2022 21:05:00 +0000
Message-ID: <201836.r1194908375@nixpkgs.nixlore.dev>
In-Reply-To: <201836@nixpkgs.nixlore.dev>
References: <201836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201836#pullrequestreview-1194908375
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last round of testing.

Tested with no issues:
```
kodi.packages.libretro-genplus
kodi.packages.libretro-mgba
kodi.packages.libretro-snes9x
kodi.packages.orftvthek
kodi.packages.svtplay
kodi.packages.visualization-waveform
```

Not tested, I just installed them. Could not find a use case to test them.
```
kodi.packages.pvr-iptvsimple
kodi.packages.vfs-libarchive
kodi.packages.vfs-sftp
```
Conclusion: Apart from `svtplay` everything seems to work.

Thanks for the packaging work.
