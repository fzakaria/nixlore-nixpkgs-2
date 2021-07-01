From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos: use only URI fragment in manual options links
Date: Thu, 01 Jul 2021 11:46:07 +0000
Message-ID: <128878.patch.45a5a6815c90@nixpkgs.nixlore.dev>
In-Reply-To: <128878@nixpkgs.nixlore.dev>
References: <128878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128878/commits/45a5a6815c90cddd21b358a6bd314f777b01821f
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/configuration/adding-custom-packages.section.md    | 2 +-
 .../doc/manual/configuration/customizing-packages.section.md  | 2 +-
 .../from_md/configuration/adding-custom-packages.section.xml  | 3 +--
 .../from_md/configuration/customizing-packages.section.xml    | 4 ++--
 4 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/nixos/doc/manual/configuration/adding-custom-packages.section.md b/nixos/doc/manual/configuration/adding-custom-packages.section.md
index 14370c891260..5d1198fb0f41 100644
--- a/nixos/doc/manual/configuration/adding-custom-packages.section.md
+++ b/nixos/doc/manual/configuration/adding-custom-packages.section.md
@@ -13,7 +13,7 @@ $ cd nixpkgs
 ```
 
 Then you write and test the package as described in the Nixpkgs manual.
-Finally, you add it to [`environment.systemPackages`](options.html#opt-environment.systemPackages), e.g.
+Finally, you add it to [](#opt-environment.systemPackages), e.g.
 
 ```nix
 environment.systemPackages = [ pkgs.my-package ];
diff --git a/nixos/doc/manual/configuration/customizing-packages.section.md b/nixos/doc/manual/configuration/customizing-packages.section.md
index 480aed61211e..bceeeb2d7a16 100644
--- a/nixos/doc/manual/configuration/customizing-packages.section.md
+++ b/nixos/doc/manual/configuration/customizing-packages.section.md
@@ -28,7 +28,7 @@ arguments specified by you. So here the function argument `gtk` gets the
 value `pkgs.gtk3`, causing Emacs to depend on GTK 3. (The parentheses
 are necessary because in Nix, function application binds more weakly
 than list construction, so without them,
-[`environment.systemPackages`](options.html#opt-environment.systemPackages)
+[](#opt-environment.systemPackages)
 would be a list with two elements.)
 
 Even greater customisation is possible using the function
diff --git a/nixos/doc/manual/from_md/configuration/adding-custom-packages.section.xml b/nixos/doc/manual/from_md/configuration/adding-custom-packages.section.xml
index 80e3aa692128..4fa40d61966e 100644
--- a/nixos/doc/manual/from_md/configuration/adding-custom-packages.section.xml
+++ b/nixos/doc/manual/from_md/configuration/adding-custom-packages.section.xml
@@ -16,8 +16,7 @@ $ cd nixpkgs
   <para>
     Then you write and test the package as described in the Nixpkgs
     manual. Finally, you add it to
-    <link xlink:href="options.html#opt-environment.systemPackages"><literal>environment.systemPackages</literal></link>,
-    e.g.
+    <xref linkend="opt-environment.systemPackages" />, e.g.
   </para>
   <programlisting language="bash">
 environment.systemPackages = [ pkgs.my-package ];
diff --git a/nixos/doc/manual/from_md/configuration/customizing-packages.section.xml b/nixos/doc/manual/from_md/configuration/customizing-packages.section.xml
index 661fb8475b38..f78b5dc5460c 100644
--- a/nixos/doc/manual/from_md/configuration/customizing-packages.section.xml
+++ b/nixos/doc/manual/from_md/configuration/customizing-packages.section.xml
@@ -33,8 +33,8 @@ environment.systemPackages = [ (pkgs.emacs.override { gtk = pkgs.gtk3; }) ];
     <literal>pkgs.gtk3</literal>, causing Emacs to depend on GTK 3. (The
     parentheses are necessary because in Nix, function application binds
     more weakly than list construction, so without them,
-    <link xlink:href="options.html#opt-environment.systemPackages"><literal>environment.systemPackages</literal></link>
-    would be a list with two elements.)
+    <xref linkend="opt-environment.systemPackages" /> would be a list
+    with two elements.)
   </para>
   <para>
     Even greater customisation is possible using the function
