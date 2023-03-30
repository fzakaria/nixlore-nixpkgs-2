From: "Billy Zaelani Malik" <m.billyzaelani@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/bigzilla: update information
Date: Thu, 30 Mar 2023 15:05:01 +0000
Message-ID: <223918.patch.bbc94f60727d@nixpkgs.nixlore.dev>
In-Reply-To: <223918@nixpkgs.nixlore.dev>
References: <223918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223918/commits/bbc94f60727d5abad1668f04725bc5a575e27e29
X-GitHub-Login: reversebeginner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                  | 12 ++++++------
 pkgs/tools/networking/pritunl-client/default.nix |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f4c0f77c1a1b..6c9e933ca015 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1974,12 +1974,6 @@
     githubId = 28444296;
     name = "Benjamin Hougland";
   };
-  bigzilla = {
-    email = "m.billyzaelani@gmail.com";
-    github = "bigzilla";
-    githubId = 20436235;
-    name = "Billy Zaelani Malik";
-  };
   billewanick = {
     email = "bill@ewanick.com";
     github = "billewanick";
@@ -10031,6 +10025,12 @@
       fingerprint = "D520 AC8D 7C96 9212 5B2B  BD3A 1AFD 1025 6B3C 714D";
     }];
   };
+  minizilla = {
+    email = "m.billyzaelani@gmail.com";
+    github = "minizilla";
+    githubId = 20436235;
+    name = "Billy Zaelani Malik";
+  };
   mir06 = {
     email = "armin.leuprecht@uni-graz.at";
     github = "mir06";
diff --git a/pkgs/tools/networking/pritunl-client/default.nix b/pkgs/tools/networking/pritunl-client/default.nix
index 8c4bfa69b180..434d4c402f7b 100644
--- a/pkgs/tools/networking/pritunl-client/default.nix
+++ b/pkgs/tools/networking/pritunl-client/default.nix
@@ -22,6 +22,6 @@ buildGoModule rec {
     description = "Pritunl OpenVPN client CLI";
     homepage = "https://github.com/pritunl/pritunl-client-electron/tree/master/cli";
     license = licenses.unfree;
-    maintainers = with maintainers; [ bigzilla ];
+    maintainers = with maintainers; [ minizilla ];
   };
 }
