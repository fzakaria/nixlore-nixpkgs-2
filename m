From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] doc,nixos/doc: unescape apostrophes
Date: Wed, 21 Dec 2022 21:57:49 +0000
Message-ID: <207150.patch.d11832fd96ec@nixpkgs.nixlore.dev>
In-Reply-To: <207150@nixpkgs.nixlore.dev>
References: <207150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207150/commits/d11832fd96ec146fc57ad11ec71dda7c0a2dee9c
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Leftovers from the CommonMark conversion.
---
 doc/builders/images/ocitools.section.md       |  2 +-
 doc/builders/packages/dlib.section.md         |  2 +-
 doc/functions/nix-gitignore.section.md        |  4 +-
 .../administration/service-mgmt.chapter.md    | 12 ++--
 .../manual/configuration/profiles.chapter.md  |  2 +-
 .../manual/configuration/user-mgmt.chapter.md |  2 +-
 .../manual/configuration/wayland.chapter.md   |  2 +-
 .../manual/configuration/x-windows.chapter.md | 14 ++---
 .../doc/manual/configuration/xfce.chapter.md  |  4 +-
 .../development/option-types.section.md       | 10 ++--
 .../development/replace-modules.section.md    |  6 +-
 .../development/settings-options.section.md   |  4 +-
 .../writing-documentation.chapter.md          |  2 +-
 .../development/writing-modules.chapter.md    |  2 +-
 .../writing-nixos-tests.section.md            | 10 ++--
 .../administration/service-mgmt.chapter.xml   | 12 ++--
 .../configuration/profiles.chapter.xml        |  2 +-
 .../configuration/user-mgmt.chapter.xml       |  2 +-
 .../from_md/configuration/wayland.chapter.xml |  7 ++-
 .../configuration/x-windows.chapter.xml       | 16 ++---
 .../from_md/configuration/xfce.chapter.xml    |  4 +-
 .../development/option-types.section.xml      | 10 ++--
 .../development/replace-modules.section.xml   |  8 +--
 .../development/settings-options.section.xml  |  4 +-
 .../writing-documentation.chapter.xml         |  2 +-
 .../development/writing-modules.chapter.xml   |  2 +-
 .../writing-nixos-tests.section.xml           | 10 ++--
 .../installation/changing-config.chapter.xml  |  6 +-
 .../installing-from-other-distro.section.xml  | 36 +++++------
 .../installation/installing-kexec.section.xml |  2 +-
 .../installation/installing-usb.section.xml   |  6 +-
 .../installation/installing.chapter.xml       |  8 +--
 .../from_md/release-notes/rl-1509.section.xml | 14 ++---
 .../from_md/release-notes/rl-1603.section.xml | 14 ++---
 .../from_md/release-notes/rl-1609.section.xml |  6 +-
 .../from_md/release-notes/rl-1703.section.xml | 10 ++--
 .../from_md/release-notes/rl-1709.section.xml | 34 +++++------
 .../from_md/release-notes/rl-1803.section.xml | 12 ++--
 .../from_md/release-notes/rl-1809.section.xml | 12 ++--
 .../from_md/release-notes/rl-1903.section.xml | 22 +++----
 .../from_md/release-notes/rl-1909.section.xml | 42 ++++++-------
 .../from_md/release-notes/rl-2003.section.xml | 60 +++++++++----------
 .../from_md/release-notes/rl-2009.section.xml | 46 +++++++-------
 .../from_md/release-notes/rl-2105.section.xml | 34 +++++------
 .../from_md/release-notes/rl-2111.section.xml |  2 +-
 .../installation/changing-config.chapter.md   |  4 +-
 .../installing-from-other-distro.section.md   | 38 ++++++------
 .../installation/installing-kexec.section.md  |  2 +-
 .../installation/installing-usb.section.md    |  2 +-
 .../manual/installation/installing.chapter.md |  8 +--
 .../manual/release-notes/rl-1509.section.md   | 12 ++--
 .../manual/release-notes/rl-1603.section.md   | 14 ++---
 .../manual/release-notes/rl-1609.section.md   |  6 +-
 .../manual/release-notes/rl-1703.section.md   | 10 ++--
 .../manual/release-notes/rl-1709.section.md   | 16 ++---
 .../manual/release-notes/rl-1803.section.md   | 10 ++--
 .../manual/release-notes/rl-1809.section.md   | 10 ++--
 .../manual/release-notes/rl-1903.section.md   | 16 ++---
 .../manual/release-notes/rl-1909.section.md   | 30 +++++-----
 .../manual/release-notes/rl-2003.section.md   | 58 +++++++++---------
 .../manual/release-notes/rl-2009.section.md   | 40 ++++++-------
 .../manual/release-notes/rl-2105.section.md   | 30 +++++-----
 .../manual/release-notes/rl-2111.section.md   |  2 +-
 63 files changed, 416 insertions(+), 415 deletions(-)

[nixlore: this patch is 266399 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/builders/images/ocitools.section.md b/doc/builders/images/ocitools.section.md
diff --git a/doc/builders/packages/dlib.section.md b/doc/builders/packages/dlib.section.md
diff --git a/doc/functions/nix-gitignore.section.md b/doc/functions/nix-gitignore.section.md
diff --git a/nixos/doc/manual/administration/service-mgmt.chapter.md b/nixos/doc/manual/administration/service-mgmt.chapter.md
diff --git a/nixos/doc/manual/configuration/profiles.chapter.md b/nixos/doc/manual/configuration/profiles.chapter.md
diff --git a/nixos/doc/manual/configuration/user-mgmt.chapter.md b/nixos/doc/manual/configuration/user-mgmt.chapter.md
diff --git a/nixos/doc/manual/configuration/wayland.chapter.md b/nixos/doc/manual/configuration/wayland.chapter.md
diff --git a/nixos/doc/manual/configuration/x-windows.chapter.md b/nixos/doc/manual/configuration/x-windows.chapter.md
diff --git a/nixos/doc/manual/configuration/xfce.chapter.md b/nixos/doc/manual/configuration/xfce.chapter.md
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
diff --git a/nixos/doc/manual/development/replace-modules.section.md b/nixos/doc/manual/development/replace-modules.section.md
diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
diff --git a/nixos/doc/manual/development/writing-documentation.chapter.md b/nixos/doc/manual/development/writing-documentation.chapter.md
diff --git a/nixos/doc/manual/development/writing-modules.chapter.md b/nixos/doc/manual/development/writing-modules.chapter.md
diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
diff --git a/nixos/doc/manual/from_md/administration/service-mgmt.chapter.xml b/nixos/doc/manual/from_md/administration/service-mgmt.chapter.xml
diff --git a/nixos/doc/manual/from_md/configuration/profiles.chapter.xml b/nixos/doc/manual/from_md/configuration/profiles.chapter.xml
diff --git a/nixos/doc/manual/from_md/configuration/user-mgmt.chapter.xml b/nixos/doc/manual/from_md/configuration/user-mgmt.chapter.xml
diff --git a/nixos/doc/manual/from_md/configuration/wayland.chapter.xml b/nixos/doc/manual/from_md/configuration/wayland.chapter.xml
diff --git a/nixos/doc/manual/from_md/configuration/x-windows.chapter.xml b/nixos/doc/manual/from_md/configuration/x-windows.chapter.xml
diff --git a/nixos/doc/manual/from_md/configuration/xfce.chapter.xml b/nixos/doc/manual/from_md/configuration/xfce.chapter.xml
diff --git a/nixos/doc/manual/from_md/development/option-types.section.xml b/nixos/doc/manual/from_md/development/option-types.section.xml
diff --git a/nixos/doc/manual/from_md/development/replace-modules.section.xml b/nixos/doc/manual/from_md/development/replace-modules.section.xml
diff --git a/nixos/doc/manual/from_md/development/settings-options.section.xml b/nixos/doc/manual/from_md/development/settings-options.section.xml
diff --git a/nixos/doc/manual/from_md/development/writing-documentation.chapter.xml b/nixos/doc/manual/from_md/development/writing-documentation.chapter.xml
diff --git a/nixos/doc/manual/from_md/development/writing-modules.chapter.xml b/nixos/doc/manual/from_md/development/writing-modules.chapter.xml
diff --git a/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml b/nixos/doc/manual/from_md/development/writing-nixos-tests.section.xml
diff --git a/nixos/doc/manual/from_md/installation/changing-config.chapter.xml b/nixos/doc/manual/from_md/installation/changing-config.chapter.xml
diff --git a/nixos/doc/manual/from_md/installation/installing-from-other-distro.section.xml b/nixos/doc/manual/from_md/installation/installing-from-other-distro.section.xml
diff --git a/nixos/doc/manual/from_md/installation/installing-kexec.section.xml b/nixos/doc/manual/from_md/installation/installing-kexec.section.xml
diff --git a/nixos/doc/manual/from_md/installation/installing-usb.section.xml b/nixos/doc/manual/from_md/installation/installing-usb.section.xml
diff --git a/nixos/doc/manual/from_md/installation/installing.chapter.xml b/nixos/doc/manual/from_md/installation/installing.chapter.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-1509.section.xml b/nixos/doc/manual/from_md/release-notes/rl-1509.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-1603.section.xml b/nixos/doc/manual/from_md/release-notes/rl-1603.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-1609.section.xml b/nixos/doc/manual/from_md/release-notes/rl-1609.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-1703.section.xml b/nixos/doc/manual/from_md/release-notes/rl-1703.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-1709.section.xml b/nixos/doc/manual/from_md/release-notes/rl-1709.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-1803.section.xml b/nixos/doc/manual/from_md/release-notes/rl-1803.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-1809.section.xml b/nixos/doc/manual/from_md/release-notes/rl-1809.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-1903.section.xml b/nixos/doc/manual/from_md/release-notes/rl-1903.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-1909.section.xml b/nixos/doc/manual/from_md/release-notes/rl-1909.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-2003.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2003.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-2009.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2009.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-2105.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2105.section.xml
diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
diff --git a/nixos/doc/manual/installation/changing-config.chapter.md b/nixos/doc/manual/installation/changing-config.chapter.md
diff --git a/nixos/doc/manual/installation/installing-from-other-distro.section.md b/nixos/doc/manual/installation/installing-from-other-distro.section.md
diff --git a/nixos/doc/manual/installation/installing-kexec.section.md b/nixos/doc/manual/installation/installing-kexec.section.md
diff --git a/nixos/doc/manual/installation/installing-usb.section.md b/nixos/doc/manual/installation/installing-usb.section.md
diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
diff --git a/nixos/doc/manual/release-notes/rl-1509.section.md b/nixos/doc/manual/release-notes/rl-1509.section.md
diff --git a/nixos/doc/manual/release-notes/rl-1603.section.md b/nixos/doc/manual/release-notes/rl-1603.section.md
diff --git a/nixos/doc/manual/release-notes/rl-1609.section.md b/nixos/doc/manual/release-notes/rl-1609.section.md
diff --git a/nixos/doc/manual/release-notes/rl-1703.section.md b/nixos/doc/manual/release-notes/rl-1703.section.md
diff --git a/nixos/doc/manual/release-notes/rl-1709.section.md b/nixos/doc/manual/release-notes/rl-1709.section.md
diff --git a/nixos/doc/manual/release-notes/rl-1803.section.md b/nixos/doc/manual/release-notes/rl-1803.section.md
diff --git a/nixos/doc/manual/release-notes/rl-1809.section.md b/nixos/doc/manual/release-notes/rl-1809.section.md
diff --git a/nixos/doc/manual/release-notes/rl-1903.section.md b/nixos/doc/manual/release-notes/rl-1903.section.md
diff --git a/nixos/doc/manual/release-notes/rl-1909.section.md b/nixos/doc/manual/release-notes/rl-1909.section.md
diff --git a/nixos/doc/manual/release-notes/rl-2003.section.md b/nixos/doc/manual/release-notes/rl-2003.section.md
diff --git a/nixos/doc/manual/release-notes/rl-2009.section.md b/nixos/doc/manual/release-notes/rl-2009.section.md
diff --git a/nixos/doc/manual/release-notes/rl-2105.section.md b/nixos/doc/manual/release-notes/rl-2105.section.md
diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md

The whole patch: https://github.com/NixOS/nixpkgs/commit/d11832fd96ec146fc57ad11ec71dda7c0a2dee9c.patch
