From: "Tim Fenney" <kodekata@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Change also xml.
Date: Sat, 04 Feb 2023 21:47:28 +0000
Message-ID: <214616.patch.82fc77336fd5@nixpkgs.nixlore.dev>
In-Reply-To: <214616@nixpkgs.nixlore.dev>
References: <214616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214616/commits/82fc77336fd5d4275bdc0192f042c872292bb809
X-GitHub-Login: timfenney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/from_md/configuration/xfce.chapter.xml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/from_md/configuration/xfce.chapter.xml b/nixos/doc/manual/from_md/configuration/xfce.chapter.xml
index 27659f269a98..22a5d9875ffe 100644
--- a/nixos/doc/manual/from_md/configuration/xfce.chapter.xml
+++ b/nixos/doc/manual/from_md/configuration/xfce.chapter.xml
@@ -63,7 +63,8 @@ Thunar:2410): GVFS-RemoteVolumeMonitor-WARNING **: remote volume monitor with db
 $ xfconf-query -c xfce4-session -p /compat/LaunchGNOME -s true
 </programlisting>
     <para>
-      It is necessary to logout and login again for this to take effect.
+      It is necessary to log out and log in again for this to take
+      effect.
     </para>
   </section>
 </chapter>
