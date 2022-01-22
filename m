From: "Matt Votava" <mvnetbiz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/swaync: added entry to release notes
Date: Sat, 22 Jan 2022 10:24:05 +0000
Message-ID: <156153.patch.85cfc6c927bb@nixpkgs.nixlore.dev>
In-Reply-To: <156153@nixpkgs.nixlore.dev>
References: <156153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156153/commits/85cfc6c927bbe9b4045f9d8e4b990c40cc8e0063
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/from_md/release-notes/rl-2205.section.xml   | 10 ++++++++++
 nixos/doc/manual/release-notes/rl-2205.section.md      |  4 ++++
 2 files changed, 14 insertions(+)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 9a7b16b464b2..9b948dda7e91 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -609,6 +609,16 @@
           <literal>programs.starship.settings</literal>.
         </para>
       </listitem>
+      <listitem>
+        <para>
+          A new module was added for
+          <link xlink:href="https://github.com/ErikReider/SwayNotificationCenter">SwayNotificationCenter</link>,
+          a notification daemon with a GTK gui for Wayland compositors,
+          providing the options
+          <literal>programs.swaync.enable</literal> and
+          <literal>programs.swaync.package</literal>.
+        </para>
+      </listitem>
       <listitem>
         <para>
           <literal>services.mattermost.plugins</literal> has been added
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 747fcacff10b..08ec507ff854 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -210,6 +210,10 @@ In addition to numerous new and upgraded packages, this release has the followin
 - A new module was added for the [Starship](https://starship.rs/) shell prompt,
   providing the options `programs.starship.enable` and `programs.starship.settings`.
 
+- A new module was added for [SwayNotificationCenter](https://github.com/ErikReider/SwayNotificationCenter),
+  a notification daemon with a GTK gui for Wayland compositors,
+  providing the options `programs.swaync.enable` and `programs.swaync.package`.
+
 - `services.mattermost.plugins` has been added to allow the declarative installation of Mattermost plugins.
   Plugins are automatically repackaged using autoPatchelf.
 
