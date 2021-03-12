From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] kodi: plugins cleanup
Date: Fri, 12 Mar 2021 19:33:54 +0000
Message-ID: <115871.r611091271@nixpkgs.nixlore.dev>
In-Reply-To: <115871@nixpkgs.nixlore.dev>
References: <115871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115871#pullrequestreview-611091271
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for this, I like the new way of managing plugins much more!

Tested the execution of kodi-wayland with the vfs-sftp plugin, and it works great.

I do not have anything to say about the implementation, looks clean to me!

---

Result of `nix-review pr 115871` [1](https://github.com/Mic92/nix-review)

  4 package are marked as broken and were skipped:
- kodiPackages.advanced-emulator-launcher (kodiPackages.kodi)
  - kodiPackages.advanced-launcher (kodiPackages.kodi)
  - kodiPackages.simpleplugin (kodiPackages.kodi)
  - kodiPackages.yatp (kodiPackages.kodi)

  1 package were blacklisted:
- tests.nixos-functions.nixos-test (kodiPackages.kodi)

  16 package were built:
- kodi (kodiPackages.kodi)
  - kodi-gbm (kodiPackages.kodi)
  - kodi-wayland (kodiPackages.kodi)
  - kodiPackages.inputstream-adaptive (kodiPackages.kodi)
  - kodiPackages.joystick (kodiPackages.kodi)
  - kodiPackages.kodi-platform (kodiPackages.kodi)
  - kodiPackages.osmc-skin (kodiPackages.kodi)
  - kodiPackages.pdfreader (kodiPackages.kodi)
  - kodiPackages.pvr-hdhomerun (kodiPackages.kodi)
  - kodiPackages.pvr-hts (kodiPackages.kodi)
  - kodiPackages.pvr-iptvsimple (kodiPackages.kodi)
  - kodiPackages.steam-controller (kodiPackages.kodi)
  - kodiPackages.steam-launcher (kodiPackages.kodi)
  - kodiPackages.svtplay (kodiPackages.kodi)
  - kodiPackages.vfs-libarchive (kodiPackages.kodi)
  - kodiPackages.vfs-sftp (kodiPackages.kodi)

Reviewed-by: minijackson <minijackson@users.noreply.github.com>
