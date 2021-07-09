From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] klavaro: another icon fix per PR feedback
Date: Fri, 09 Jul 2021 01:11:36 +0000
Message-ID: <129707.patch.5dd15bb54cb9@nixpkgs.nixlore.dev>
In-Reply-To: <129707@nixpkgs.nixlore.dev>
References: <129707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129707/commits/5dd15bb54cb9e8eebc285b9a7c871051ec1e8baf
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/klavaro/icons.patch | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/games/klavaro/icons.patch b/pkgs/games/klavaro/icons.patch
index 750a899d23d6..1717fdf44e68 100644
--- a/pkgs/games/klavaro/icons.patch
+++ b/pkgs/games/klavaro/icons.patch
@@ -9,6 +9,15 @@
                        </object>
                        <packing>
                          <property name="expand">False</property>
+@@ -708,7 +708,7 @@
+                     <property name="can-default">True</property>
+                     <property name="has-default">True</property>
+                     <property name="tooltip-text" translatable="yes">Drag and drop text here to practice with it.</property>
+-                    <property name="secondary-icon-name">gtk-clear</property>
++                    <property name="secondary-icon-name">edit-clear</property>
+                     <property name="secondary-icon-tooltip-text" translatable="yes">Press here to restart the exercise. Hotkey: [Ctrl-R]</property>
+                     <property name="secondary-icon-tooltip-markup" translatable="yes">Press here to restart the exercise. Hotkey: [Ctrl-R]</property>
+                     <signal name="activate" handler="on_entry_mesg_activate" after="yes" swapped="no"/>
 @@ -1232,7 +1232,7 @@
                        <object class="GtkImage" id="image27">
                          <property name="visible">True</property>
