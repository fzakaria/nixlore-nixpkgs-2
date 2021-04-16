From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: use LTS jdk11
Date: Fri, 16 Apr 2021 11:50:18 +0000
Message-ID: <119603.c821120319@nixpkgs.nixlore.dev>
In-Reply-To: <119603@nixpkgs.nixlore.dev>
References: <119603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119603#issuecomment-821120319
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 119603` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

14 packages built:

- kodi (kodiPackages.kodi)
- kodiPackages.a4ksubtitles
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.netflix
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.steam-controller
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-sftp

---
```
kodi: Ask if output path include (1.8M) could be split with outputs = [ ... "dev" ];
```
