From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/53] nixos/manual: normalize <function> -> <literal>
Date: Wed, 04 Jan 2023 08:06:43 +0000
Message-ID: <208983.patch.21c0c631bc78@nixpkgs.nixlore.dev>
In-Reply-To: <208983@nixpkgs.nixlore.dev>
References: <208983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208983/commits/21c0c631bc78aac892634f539d07db95897119f7
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use <literal> instead since markdown will have them as inline code blocks.
---
 nixos/modules/services/editors/emacs.xml      | 8 ++++----
 nixos/modules/services/web-apps/discourse.xml | 2 +-
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/editors/emacs.xml b/nixos/modules/services/editors/emacs.xml
index 176766fdf411..e60dfe3b72f8 100644
--- a/nixos/modules/services/editors/emacs.xml
+++ b/nixos/modules/services/editors/emacs.xml
@@ -124,8 +124,8 @@
 
    <para>
     Under NixOS, you can continue to use
-    <function>package-list-packages</function> and
-    <function>package-install</function> to install packages. You can also
+    <literal>package-list-packages</literal> and
+    <literal>package-install</literal> to install packages. You can also
     declare the set of Emacs packages you need using the derivations from
     Nixpkgs. The rest of this section discusses declarative installation of
     Emacs packages through nixpkgs.
@@ -383,7 +383,7 @@ services.emacs.package = import /home/cassou/.emacs.d { pkgs = pkgs; };
    <para>
     The <varname>services.emacs.package</varname> option allows a custom
     derivation to be used, for example, one created by
-    <function>emacsWithPackages</function>.
+    <literal>emacsWithPackages</literal>.
    </para>
 
    <para>
@@ -523,7 +523,7 @@ systemctl --user enable emacs
    <title>Accessing man pages</title>
 
    <para>
-    You can use <function>woman</function> to get completion of all available
+    You can use <literal>woman</literal> to get completion of all available
     man pages. For example, type <literal>M-x woman &lt;RET&gt; nixos-rebuild
     &lt;RET&gt;.</literal>
    </para>
diff --git a/nixos/modules/services/web-apps/discourse.xml b/nixos/modules/services/web-apps/discourse.xml
index d9dc28fa5e4e..d9c0d369699f 100644
--- a/nixos/modules/services/web-apps/discourse.xml
+++ b/nixos/modules/services/web-apps/discourse.xml
@@ -293,7 +293,7 @@ services.discourse = {
       Much of the packaging can be done automatically by the
       <filename>nixpkgs/pkgs/servers/web-apps/discourse/update.py</filename>
       script - just add the plugin to the <literal>plugins</literal>
-      list in the <function>update_plugins</function> function and run
+      list in the <literal>update_plugins</literal> function and run
       the script:
       <programlisting language="bash">
 ./update.py update-plugins
