From: "ThePixelCode" <72231627+thepixelcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Added myself as a maintainer
Date: Mon, 11 Sep 2023 03:21:22 +0000
Message-ID: <254488.patch.7f9758acdecc@nixpkgs.nixlore.dev>
In-Reply-To: <254488@nixpkgs.nixlore.dev>
References: <254488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254488/commits/7f9758acdecc62d030cb98162eb2ba5cf55eed74
X-GitHub-Login: ThePixelCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         | 6 ++++++
 pkgs/development/tools/nwjs/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 33043a777594..22736c4e3f7a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17100,6 +17100,12 @@
     github = "thenonameguy";
     githubId = 2217181;
   };
+  thepixelcode = {
+    email = "thepixelcode@duck.com";
+    name = "Samuel B.";
+    github = "ThePixelCode";
+    githubId = 72231627;
+  };
   therealansh = {
     email = "tyagiansh23@gmail.com";
     github = "therealansh";
diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
index ba2108ee0173..7d212f039259 100644
--- a/pkgs/development/tools/nwjs/default.nix
+++ b/pkgs/development/tools/nwjs/default.nix
@@ -89,7 +89,7 @@ in stdenv.mkDerivation rec {
     description = "An app runtime based on Chromium and node.js";
     homepage = "https://nwjs.io/";
     platforms = ["i686-linux" "x86_64-linux"];
-    maintainers = [ maintainers.offline ];
+    maintainers = [ maintainers.offline maintainers.thepixelcode ];
     license = licenses.bsd3;
   };
 }
