From: "Jordan Doyle" <jordan@doyle.la>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bin-paste: add w4 to maintainers
Date: Wed, 23 Mar 2022 19:19:33 +0000
Message-ID: <165488.patch.d6739b79c323@nixpkgs.nixlore.dev>
In-Reply-To: <165488@nixpkgs.nixlore.dev>
References: <165488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165488/commits/d6739b79c3235dab0d352ad0402ab3429c95d280
X-GitHub-Login: w4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    | 9 +++++++++
 pkgs/servers/bin-paste/default.nix | 1 +
 2 files changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 977233b7cf91..65bd70f2948d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14749,6 +14749,15 @@
     githubId = 3889405;
     name = "vyp";
   };
+  w4 = {
+    email = "jordan@doyle.la";
+    github = "w4";
+    githubId = 5258114;
+    name = "Jordan Doyle";
+    keys = [{
+      fingerprint = "327D 73A1 FEF2 CDA5 1140  1183 1EA6 BAE6 F66D C49A";
+    }];
+  };
   wackbyte = {
     name = "wackbyte";
     email = "wackbyte@pm.me";
diff --git a/pkgs/servers/bin-paste/default.nix b/pkgs/servers/bin-paste/default.nix
index 52220ff1d4c4..ebf8dde84f84 100644
--- a/pkgs/servers/bin-paste/default.nix
+++ b/pkgs/servers/bin-paste/default.nix
@@ -20,5 +20,6 @@ rustPlatform.buildRustPackage rec {
     description = "Paste bin";
     homepage = "https://github.com/w4/bin";
     license = licenses.wtfpl;
+    maintainers = [ maintainers.w4 ];
   };
 }
