From: "Mohammad Kefah" <missa18@ku.edu.tr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add mktip
Date: Sat, 15 Oct 2022 14:57:12 +0000
Message-ID: <196149.patch.fba19d0290ca@nixpkgs.nixlore.dev>
In-Reply-To: <196149@nixpkgs.nixlore.dev>
References: <196149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196149/commits/fba19d0290ca8a17fc595fbc4eb15d947a171931
X-GitHub-Login: mktip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                     | 9 +++++++++
 pkgs/applications/networking/circumflex/default.nix | 1 +
 2 files changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index ff6715ec849f..186d4906e3ec 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9066,6 +9066,15 @@
       fingerprint = "E90C BA34 55B3 6236 740C  038F 0D94 8CE1 9CF4 9C5F";
     }];
   };
+  mktip = {
+    email = "mo.issa.ok+nix@gmail.com";
+    github = "mktip";
+    githubId = 45905717;
+    name = "Mohammad Issa";
+    keys = [{
+      fingerprint = "64BE BF11 96C3 DD7A 443E  8314 1DC0 82FA DE5B A863";
+    }];
+  };
   mlieberman85 = {
     email = "mlieberman85@gmail.com";
     github = "mlieberman85";
diff --git a/pkgs/applications/networking/circumflex/default.nix b/pkgs/applications/networking/circumflex/default.nix
index da6f224b8d9e..71fe5b97b8bf 100644
--- a/pkgs/applications/networking/circumflex/default.nix
+++ b/pkgs/applications/networking/circumflex/default.nix
@@ -24,6 +24,7 @@ buildGoModule rec {
     description = "A command line tool for browsing Hacker News in your terminal";
     homepage = "https://github.com/bensadeh/circumflex";
     license = licenses.agpl3;
+    maintainers = with maintainers; [ mktip ];
     mainProgram = "clx";
   };
 }
