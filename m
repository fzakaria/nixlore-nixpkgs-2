From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/doc: Hold off on NixOps 2 info until released
Date: Thu, 10 Mar 2022 21:49:27 +0000
Message-ID: <163617.patch.d9dccae07c63@nixpkgs.nixlore.dev>
In-Reply-To: <163617@nixpkgs.nixlore.dev>
References: <163617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163617/commits/d9dccae07c638adb2d1eed6a722e01e9063bda97
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/development/option-types.section.md          | 3 +--
 nixos/doc/manual/from_md/development/option-types.section.xml | 3 +--
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index e4e6cfec957f..9b35e6630144 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -237,8 +237,7 @@ Value types are types that take a value parameter.
     One use case for this type is the type of a "default" module that allow the
     user to affect all submodules in an `attrsOf submodule` at once. This is
     more convenient and discoverable than expecting the module user to
-    type-merge with the `attrsOf submodule` option. NixOps uses this type in
-    `network.defaults`.
+    type-merge with the `attrsOf submodule` option.
 
 ## Composed Types {#sec-option-types-composed}
 
diff --git a/nixos/doc/manual/from_md/development/option-types.section.xml b/nixos/doc/manual/from_md/development/option-types.section.xml
index e3d161e4d351..929d5302ed41 100644
--- a/nixos/doc/manual/from_md/development/option-types.section.xml
+++ b/nixos/doc/manual/from_md/development/option-types.section.xml
@@ -460,8 +460,7 @@
             all submodules in an <literal>attrsOf submodule</literal> at
             once. This is more convenient and discoverable than
             expecting the module user to type-merge with the
-            <literal>attrsOf submodule</literal> option. NixOps uses
-            this type in <literal>network.defaults</literal>.
+            <literal>attrsOf submodule</literal> option.
           </para>
         </listitem>
       </varlistentry>
