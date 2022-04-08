From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: More robust handling of kodi webserver assets
Date: Fri, 08 Apr 2022 11:06:57 +0000
Message-ID: <163966.r936285741@nixpkgs.nixlore.dev>
In-Reply-To: <163966@nixpkgs.nixlore.dev>
References: <163966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163966#pullrequestreview-936285741
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested this for a bit and can confirm that the web interface works fine. The only bug I found was that I could not stream video (the "Local" way of playing from the web interface), but this is the same as before. Might be because I'm using an SFTP source. Weird thing is that it infinitely loads for kodi, and displays an error for kodi-wayland :smile:.

Anyways, great stuff, thanks for spending time on this!

---

Result of `nixpkgs-review pr 163966` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  22 packages built:

- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.archive_tool
- kodiPackages.iagl
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.libretro
- kodiPackages.libretro-genplus
- kodiPackages.libretro-mgba
- kodiPackages.libretro-snes9x
- kodiPackages.netflix
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.steam-controller
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-sftp

Reviewed-by: minijackson <minijackson@users.noreply.github.com>
