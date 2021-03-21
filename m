From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodi.packages.jellyfin: init at 0.7.1, a few fixups
Date: Sun, 21 Mar 2021 14:33:15 +0000
Message-ID: <117034.c803592680@nixpkgs.nixlore.dev>
In-Reply-To: <117034@nixpkgs.nixlore.dev>
References: <117034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117034#issuecomment-803592680
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very nice find! I'm quite interested in this add-on, I just wish I knew about it sooner. Tested it with my Jellyfin server, and it seems to work fine. Here's the build I tested it with:
```
nix build --impure --expr "with import ./nixpkgs {}; (kodi-wayland.withPackages (p: with p; [ jellyfin ]))"
```
---

Result of `nix-review pr 117034` [1](https://github.com/Mic92/nix-review)

  25 package were built:
- kodiPackages.certifi
  - kodiPackages.chardet
  - kodiPackages.dateutil
  - kodiPackages.idna
  - kodiPackages.inputstream-adaptive
  - kodiPackages.inputstreamhelper
  - kodiPackages.jellyfin
  - kodiPackages.joystick
  - kodiPackages.kodi-six
  - kodiPackages.myconnpy
  - kodiPackages.netflix
  - kodiPackages.osmc-skin
  - kodiPackages.pdfreader
  - kodiPackages.pvr-hdhomerun
  - kodiPackages.pvr-hts
  - kodiPackages.pvr-iptvsimple
  - kodiPackages.requests
  - kodiPackages.signals
  - kodiPackages.six
  - kodiPackages.steam-controller
  - kodiPackages.steam-launcher
  - kodiPackages.svtplay
  - kodiPackages.urllib3
  - kodiPackages.vfs-libarchive
  - kodiPackages.vfs-sftp
