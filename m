From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] added maintainer
Date: Sun, 14 Mar 2021 17:54:54 +0000
Message-ID: <116334.patch.591718fc46c9@nixpkgs.nixlore.dev>
In-Reply-To: <116334@nixpkgs.nixlore.dev>
References: <116334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116334/commits/591718fc46c93524b009c6885827d6e95b40f50f
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 pkgs/servers/grakn/grakn.nix    | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 94588050cc4a..a835c22cb6a0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3393,6 +3393,12 @@
       fingerprint = "74B1 F67D 8E43 A94A 7554  0768 9CCC E364 02CB 49A6";
     }];
   };
+  haskie = {
+    name = "Fabian Schneider";
+    email = "faebl.taylor@pm.me";
+    github = "haskie-lambda";
+    githubId = 23012490;
+  };
   haslersn = {
     email = "haslersn@fius.informatik.uni-stuttgart.de";
     github = "haslersn";
diff --git a/pkgs/servers/grakn/grakn.nix b/pkgs/servers/grakn/grakn.nix
index 13342b9f9494..469e13c39e7e 100644
--- a/pkgs/servers/grakn/grakn.nix
+++ b/pkgs/servers/grakn/grakn.nix
@@ -80,5 +80,6 @@ ${graknHome}/grakn \$@;
         homepage = "https://www.grakn.ai/";
         license = licenses.gpl3Plus;
         platforms = platforms.all;
+        maintainers = [ maintainers.haskie ];
     };
 }
