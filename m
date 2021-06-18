From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/doc: fix typos
Date: Fri, 18 Jun 2021 15:18:37 +0000
Message-ID: <127367.patch.d67d4ee6a197@nixpkgs.nixlore.dev>
In-Reply-To: <127367@nixpkgs.nixlore.dev>
References: <127367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127367/commits/d67d4ee6a197dee4cb2306bdcd25b4a2b9d336c7
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/from_md/release-notes/rl-2205.section.xml | 4 ++--
 nixos/doc/manual/release-notes/rl-2205.section.md          | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index e798996f4f4a..29a63a454aba 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -1812,9 +1812,9 @@
           When setting
           <link linkend="opt-i18n.inputMethod.enabled">i18n.inputMethod.enabled</link>
           to <literal>fcitx5</literal>, it no longer creates
-          coresponding systemd user services. It now relies on XDG
+          corresponding systemd user services. It now relies on XDG
           autostart files to start and work properly in your desktop
-          seesions. If your are using only a window manager without a
+          sessions. If you are using only a window manager without a
           desktop manager, you need to enable
           <literal>services.xserver.desktopManager.runXdgAutostartIfNone</literal>
           or using the <literal>dex</literal> package to make
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index fa0c3867e97d..c4fff8627d0c 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -662,9 +662,9 @@ In addition to numerous new and upgraded packages, this release has the followin
   This replaces helpers like the `dex` package.
 
 - When setting [i18n.inputMethod.enabled](#opt-i18n.inputMethod.enabled) to `fcitx5`,
-  it no longer creates coresponding systemd user services.
-  It now relies on XDG autostart files to start and work properly in your desktop seesions.
-  If your are using only a window manager without a desktop manager, you need to enable
+  it no longer creates corresponding systemd user services.
+  It now relies on XDG autostart files to start and work properly in your desktop sessions.
+  If you are using only a window manager without a desktop manager, you need to enable
   `services.xserver.desktopManager.runXdgAutostartIfNone` or using the `dex` package to make `fcitx5` work.
 
 - A new module was added for the Envoy reverse proxy, providing the options `services.envoy.enable` and `services.envoy.settings`.
