From: "marsupialgutz" <mars@possums.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/25] Removed unneeded things
Date: Tue, 24 May 2022 00:38:35 +0000
Message-ID: <174215.patch.392ad989c105@nixpkgs.nixlore.dev>
In-Reply-To: <174215@nixpkgs.nixlore.dev>
References: <174215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174215/commits/392ad989c10551cc73f092774595ec2dc9119000
X-GitHub-Login: xorwyrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/from_md/release-notes/rl-2205.section.xml | 5 -----
 nixos/doc/manual/release-notes/rl-2205.section.md          | 2 --
 2 files changed, 7 deletions(-)

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
index 05e8f64c3848..d46d5e0f0345 100644
--- a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
+++ b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
@@ -1293,11 +1293,6 @@
           loaded.
         </para>
       </listitem>
-      <listitem>
-        <para>
-          The <literal>i3-rounded</literal> package was added at version 4.20.1.
-        </para>
-      </listitem>
       <listitem>
         <para>
           The iputils package, which is installed by default, no longer
diff --git a/nixos/doc/manual/release-notes/rl-2205.section.md b/nixos/doc/manual/release-notes/rl-2205.section.md
index 2eb7b9d9c389..edb3758dd2f1 100644
--- a/nixos/doc/manual/release-notes/rl-2205.section.md
+++ b/nixos/doc/manual/release-notes/rl-2205.section.md
@@ -519,8 +519,6 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - `idris2` now requires `--package` when using packages `contrib` and `network`, while previously these idris2 packages were automatically loaded.
 
-- The `i3-rounded` package was added at version 4.20.1.
-
 - The iputils package, which is installed by default, no longer provides the
   legacy tools `tftpd` and `traceroute6`. More tools (`ninfod`, `rarpd`, and
   `rdisc`) are going to be removed in the next release. See
