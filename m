From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/rl-2205: fix invalid link
Date: Sun, 13 Feb 2022 16:53:58 +0000
Message-ID: <159865.patch.552c9930626f@nixpkgs.nixlore.dev>
In-Reply-To: <159865@nixpkgs.nixlore.dev>
References: <159865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159865/commits/552c9930626feca85abf7075f4b925fa6c50238c
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/from_md/release-notes/rl-2205.section.xml | 5 ++---
 nixos/doc/manual/release-notes/rl-2205.section.md          | 6 +++---
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index b4b31ad4b66f..4a2177ca9e24 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -836,7 +836,7 @@
       <listitem>
         <para>
           Some top-level settings under
-          <link linkend="opt-services.epgstation">services.epgstation</link>
+          <link linkend="opt-services.epgstation.enable">services.epgstation</link>
           is now deprecated because it was redudant due to the same
           options being present in
           <link linkend="opt-services.epgstation.settings">services.epgstation.settings</link>.
@@ -844,8 +844,7 @@
       </listitem>
       <listitem>
         <para>
-          The option
-          <link linkend="opt-services.epgstation.basicAuth">services.epgstation.basicAuth</link>
+          The option <literal>services.epgstation.basicAuth</literal>
           was removed because basic authentication support was dropped
           by upstream.
         </para>
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 1c4a87352776..b8fa641a565c 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -324,12 +324,12 @@ In addition to numerous new and upgraded packages, this release has the followin
 - `pkgs.epgstation` has been upgraded from v1 to v2, resulting in incompatible
   changes in the database scheme and configuration format.
 
-- Some top-level settings under [services.epgstation](#opt-services.epgstation)
+- Some top-level settings under [services.epgstation](#opt-services.epgstation.enable)
   is now deprecated because it was redudant due to the same options being
   present in [services.epgstation.settings](#opt-services.epgstation.settings).
 
-- The option [services.epgstation.basicAuth](#opt-services.epgstation.basicAuth)
-  was removed because basic authentication support was dropped by upstream.
+- The option `services.epgstation.basicAuth` was removed because basic
+  authentication support was dropped by upstream.
 
 - The option [services.epgstation.database.passwordFile](#opt-services.epgstation.database.passwordFile)
   no longer has a default value. Make sure to set this option explicitly before
