From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: fix build for wayland and gbm
Date: Wed, 03 Mar 2021 10:40:46 +0000
Message-ID: <114935.c789616846@nixpkgs.nixlore.dev>
In-Reply-To: <114935@nixpkgs.nixlore.dev>
References: <114935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114935#issuecomment-789616846
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works great! I can run kodi-wayland without issues, and kodi-wayland can run under both wayland and X11 :tada:

---

Result of `nix-review pr 114935` [1](https://github.com/Mic92/nix-review)

  15 package were built:
- kodi (kodiPlugins.kodi)
  - kodi-gbm (kodiPlugins.kodi)
  - kodi-wayland (kodiPlugins.kodi)
  - kodiGBM (kodiPlugins.kodi)
  - kodiPlain (kodiPlugins.kodi)
  - kodiPlainWayland (kodiPlugins.kodi)
  - kodiPlugins.inputstream-adaptive (kodiPlugins.kodi)
  - kodiPlugins.joystick (kodiPlugins.kodi)
  - kodiPlugins.kodi-platform (kodiPlugins.kodi)
  - kodiPlugins.pvr-hdhomerun (kodiPlugins.kodi)
  - kodiPlugins.pvr-hts (kodiPlugins.kodi)
  - kodiPlugins.pvr-iptvsimple (kodiPlugins.kodi)
  - kodiPlugins.steam-controller (kodiPlugins.kodi)
  - kodiPlugins.vfs-libarchive (kodiPlugins.kodi)
  - kodiPlugins.vfs-sftp (kodiPlugins.kodi)
