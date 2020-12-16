From: "Artur Taranchiev" <ewok@ewok.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update maintainer
Date: Wed, 16 Dec 2020 11:22:20 +0000
Message-ID: <107020.patch.5625941e65bc@nixpkgs.nixlore.dev>
In-Reply-To: <107020@nixpkgs.nixlore.dev>
References: <107020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107020/commits/5625941e65bcc31a7bb9064bea411e2167559243
X-GitHub-Login: ewok-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        | 6 ++++++
 pkgs/tools/security/enpass/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 75bd0cf2d7a4..823c8a327378 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2857,6 +2857,12 @@
     githubId = 30512529;
     name = "Evils";
   };
+  ewok = {
+    email = "ewok@ewok.ru";
+    github = "ewok";
+    githubId = 454695;
+    name = "Artur Taranchiev";
+  };
   exfalso = {
     email = "0slemi0@gmail.com";
     github = "exfalso";
diff --git a/pkgs/tools/security/enpass/default.nix b/pkgs/tools/security/enpass/default.nix
index 576099c90b38..be2e5b06246d 100644
--- a/pkgs/tools/security/enpass/default.nix
+++ b/pkgs/tools/security/enpass/default.nix
@@ -56,7 +56,7 @@ let
       homepage = "https://www.enpass.io/";
       license = licenses.unfree;
       platforms = [ "x86_64-linux" "i686-linux"];
-      maintainers = with maintainers; [ guillaumekoenig ];
+      maintainers = with maintainers; [ ewok ];
     };
 
     buildInputs = [makeWrapper dpkg];
