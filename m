From: "Jichao Ouyang" <oyanglulu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] maintainers: add maintainer
Date: Tue, 18 May 2021 10:56:48 +0000
Message-ID: <123493.patch.703a2480fe06@nixpkgs.nixlore.dev>
In-Reply-To: <123493@nixpkgs.nixlore.dev>
References: <123493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123493/commits/703a2480fe0629786ab113e519a7b0088edc029d
X-GitHub-Login: jcouyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                        | 10 ++++++++++
 .../networking/synology-drive-client/default.nix       |  1 +
 2 files changed, 11 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e9d5e811149f..4765a9bf0b08 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4517,6 +4517,16 @@
     githubId = 938744;
     name = "John Chadwick";
   };
+  jcouyang = {
+    email = "oyanglulu@gmail.com";
+    github = "jcouyang";
+    githubId = 1235045;
+    name = "Jichao Ouyang";
+    keys = [{
+      longkeyid = "rsa2048/0xDA8B833B52604E63";
+      fingerprint = "A506 C38D 5CC8 47D0 DF01  134A DA8B 833B 5260 4E63";
+    }];
+  };
   jcumming = {
     email = "jack@mudshark.org";
     github = "jcumming";
diff --git a/pkgs/applications/networking/synology-drive-client/default.nix b/pkgs/applications/networking/synology-drive-client/default.nix
index 208ee1744643..cf45d5bf5f83 100644
--- a/pkgs/applications/networking/synology-drive-client/default.nix
+++ b/pkgs/applications/networking/synology-drive-client/default.nix
@@ -74,6 +74,7 @@ stdenv.mkDerivation {
     description = "Desktop application to synchronize files and folders between the computer and the Synology Drive server to access, browse, and share files via file browser";
     homepage = "https://www.synology.com/en-global/dsm/feature/drive";
     license = licenses.unfree;
+    maintainers = with maintainers; [ jcouyang ];
     platforms = [ "x86_64-linux" ];
   };
 }
