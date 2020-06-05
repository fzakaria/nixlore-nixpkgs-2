From: "jsravn" <jsravn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chromium is missing pipewire / #enable-webrtc-pipewire-capturer flag
Date: Fri, 05 Jun 2020 09:19:02 +0000
Message-ID: <89528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89528
X-GitHub-Login: jsravn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
This flag is available in most other major distros. It is necessary to enable screen sharing on wayland inside of chromium, combined with xlr-desktop-portal-wlr and pipewire.

It requires the `rtc_use_pipewire=true` build flag and a dependency on libpipewire02. See https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/chromium as an example.

**Metadata**

* homepage URL: https://github.com/emersion/xdg-desktop-portal-wlr/wiki/Screencast-Compatibility
* source URL:
* license: mit, bsd, gpl2+ , ...
* platforms: unix, linux, darwin, ...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89528
