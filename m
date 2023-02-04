From: "Timothy Fenney" <kodekata@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] doc/nixos: prefer the term 'login'
Date: Sat, 04 Feb 2023 21:47:26 +0000
Message-ID: <214616.patch.71eb6299ff75@nixpkgs.nixlore.dev>
In-Reply-To: <214616@nixpkgs.nixlore.dev>
References: <214616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214616/commits/71eb6299ff75c8aa58d289c3865198648e3a2390
X-GitHub-Login: timfenney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change "re-log" to "login again."
---
 nixos/doc/manual/configuration/xfce.chapter.md          | 2 +-
 nixos/doc/manual/from_md/configuration/xfce.chapter.xml | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/configuration/xfce.chapter.md b/nixos/doc/manual/configuration/xfce.chapter.md
index c331e63cfe54..6a481e20320d 100644
--- a/nixos/doc/manual/configuration/xfce.chapter.md
+++ b/nixos/doc/manual/configuration/xfce.chapter.md
@@ -54,4 +54,4 @@ run this command to do the same thing.
 $ xfconf-query -c xfce4-session -p /compat/LaunchGNOME -s true
 ```
 
-A log-out and re-log will be needed for this to take effect.
+It is necessary to logout and login again for this to take effect.
diff --git a/nixos/doc/manual/from_md/configuration/xfce.chapter.xml b/nixos/doc/manual/from_md/configuration/xfce.chapter.xml
index 7ec69b5e9b8f..27659f269a98 100644
--- a/nixos/doc/manual/from_md/configuration/xfce.chapter.xml
+++ b/nixos/doc/manual/from_md/configuration/xfce.chapter.xml
@@ -63,7 +63,7 @@ Thunar:2410): GVFS-RemoteVolumeMonitor-WARNING **: remote volume monitor with db
 $ xfconf-query -c xfce4-session -p /compat/LaunchGNOME -s true
 </programlisting>
     <para>
-      A log-out and re-log will be needed for this to take effect.
+      It is necessary to logout and login again for this to take effect.
     </para>
   </section>
 </chapter>
