From: "kaiserkarel" <k.l.kubat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] remove platforms from meta
Date: Mon, 12 Apr 2021 11:29:02 +0000
Message-ID: <119220.patch.e39f90dc94b5@nixpkgs.nixlore.dev>
In-Reply-To: <119220@nixpkgs.nixlore.dev>
References: <119220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119220/commits/e39f90dc94b5df902a9049306c397f1b9d67aa1a
X-GitHub-Login: KaiserKarel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .idea/workspace.xml                           | 55 +++++++++++++++++++
 .../tools/protoc-gen-grpc-web/default.nix     |  1 -
 2 files changed, 55 insertions(+), 1 deletion(-)
 create mode 100644 .idea/workspace.xml

diff --git a/.idea/workspace.xml b/.idea/workspace.xml
new file mode 100644
index 000000000000..670f1fbd2c40
--- /dev/null
+++ b/.idea/workspace.xml
@@ -0,0 +1,55 @@
+<?xml version="1.0" encoding="UTF-8"?>
+<project version="4">
+  <component name="CMakeSettings">
+    <configurations>
+      <configuration PROFILE_NAME="Debug" CONFIG_NAME="Debug" ENABLED="true" />
+    </configurations>
+  </component>
+  <component name="ChangeListManager">
+    <list default="true" id="84debfbc-a0f1-4f55-a198-f3e908bb4592" name="Default Changelist" comment="">
+      <change beforePath="$PROJECT_DIR$/pkgs/development/tools/protoc-gen-grpc-web/default.nix" beforeDir="false" afterPath="$PROJECT_DIR$/pkgs/development/tools/protoc-gen-grpc-web/default.nix" afterDir="false" />
+    </list>
+    <option name="SHOW_DIALOG" value="false" />
+    <option name="HIGHLIGHT_CONFLICTS" value="true" />
+    <option name="HIGHLIGHT_NON_ACTIVE_CHANGELIST" value="false" />
+    <option name="LAST_RESOLUTION" value="IGNORE" />
+  </component>
+  <component name="ClangdSettings">
+    <option name="formatViaClangd" value="false" />
+  </component>
+  <component name="Git.Settings">
+    <option name="RECENT_GIT_ROOT_PATH" value="$PROJECT_DIR$" />
+  </component>
+  <component name="ProjectId" id="1r4AElILXPY1SAE6ArteCsBNy0V" />
+  <component name="ProjectViewState">
+    <option name="hideEmptyMiddlePackages" value="true" />
+    <option name="showLibraryContents" value="true" />
+  </component>
+  <component name="PropertiesComponent">
+    <property name="RunOnceActivity.OpenProjectViewOnStart" value="true" />
+    <property name="RunOnceActivity.ShowReadmeOnStart" value="true" />
+    <property name="RunOnceActivity.cidr.known.project.marker" value="true" />
+    <property name="WebServerToolWindowFactoryState" value="false" />
+    <property name="cf.first.check.clang-format" value="false" />
+    <property name="cidr.known.project.marker" value="true" />
+    <property name="last_opened_file_path" value="$PROJECT_DIR$" />
+    <property name="node.js.detected.package.eslint" value="true" />
+    <property name="node.js.selected.package.eslint" value="(autodetect)" />
+    <property name="nodejs_package_manager_path" value="yarn" />
+  </component>
+  <component name="SpellCheckerSettings" RuntimeDictionaries="0" Folders="0" CustomDictionaries="0" DefaultDictionary="application-level" UseSingleDictionary="true" transferred="true" />
+  <component name="TaskManager">
+    <task active="true" id="Default" summary="Default task">
+      <changelist id="84debfbc-a0f1-4f55-a198-f3e908bb4592" name="Default Changelist" comment="" />
+      <created>1618224878783</created>
+      <option name="number" value="Default" />
+      <option name="presentableId" value="Default" />
+      <updated>1618224878783</updated>
+      <workItem from="1618224880509" duration="1498000" />
+    </task>
+    <servers />
+  </component>
+  <component name="TypeScriptGeneratedFilesManager">
+    <option name="version" value="3" />
+  </component>
+</project>
\ No newline at end of file
diff --git a/pkgs/development/tools/protoc-gen-grpc-web/default.nix b/pkgs/development/tools/protoc-gen-grpc-web/default.nix
index 8554f46bdbdd..c887f946d4d1 100644
--- a/pkgs/development/tools/protoc-gen-grpc-web/default.nix
+++ b/pkgs/development/tools/protoc-gen-grpc-web/default.nix
@@ -28,6 +28,5 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/grpc/grpc-web";
     maintainers = with lib.maintainers; [ kaiserkarel ];
     license = licenses.asl20;
-    platforms = platforms.linux;
   };
 }
