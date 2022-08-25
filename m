From: "Benjamin Sayers" <bsayers2302@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/docs: revised MBR partitioning steps
Date: Thu, 25 Aug 2022 19:22:16 +0000
Message-ID: <188314.patch.c9627929279e@nixpkgs.nixlore.dev>
In-Reply-To: <188314@nixpkgs.nixlore.dev>
References: <188314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188314/commits/c9627929279ebba679a357e3d5169e8011b2d692
X-GitHub-Login: diffusedlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/from_md/installation/installing.chapter.xml | 4 ++--
 nixos/doc/manual/installation/installing.chapter.md          | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/from_md/installation/installing.chapter.xml b/nixos/doc/manual/from_md/installation/installing.chapter.xml
index 59a11fdfe275..e0ff368b800c 100644
--- a/nixos/doc/manual/from_md/installation/installing.chapter.xml
+++ b/nixos/doc/manual/from_md/installation/installing.chapter.xml
@@ -247,8 +247,8 @@ OK
         </listitem>
         <listitem>
           <para>
-            Set the <emphasis>root</emphasis> partition’s boot flag to
-            on. This allows the disk to be booted from.
+            Set the root partition’s boot flag to on. This allows the
+            disk to be booted from.
           </para>
           <programlisting>
 # parted /dev/sda -- set 1 boot on
diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
index d4c0e74939d1..b1e58b14b783 100644
--- a/nixos/doc/manual/installation/installing.chapter.md
+++ b/nixos/doc/manual/installation/installing.chapter.md
@@ -183,7 +183,7 @@ update /etc/fstab.
     # parted /dev/sda -- mkpart primary 1MB -8GB
     ```
 
-3.  Set the *root* partition's boot flag to on. This allows the disk to be booted from.
+3.  Set the root partition's boot flag to on. This allows the disk to be booted from.
 
     ```ShellSession
     # parted /dev/sda -- set 1 boot on
