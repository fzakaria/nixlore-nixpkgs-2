From: "Andrei Boar" <andrey.boar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] bob: add zuzuleinen to maintainers
Date: Mon, 05 Sep 2022 09:55:11 +0000
Message-ID: <189832.patch.a1c59f9047e4@nixpkgs.nixlore.dev>
In-Reply-To: <189832@nixpkgs.nixlore.dev>
References: <189832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189832/commits/a1c59f9047e4db89fcb8a5d735a3cfd6492e9185
X-GitHub-Login: zuzuleinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                       | 6 ++++++
 pkgs/development/tools/build-managers/bob/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1f61c1c68218..e2ec65c78e77 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15196,4 +15196,10 @@
       fingerprint = "7B9E E848 D074 AE03 7A0C  651A 8ED4 DEF7 375A 30C8";
     }];
   };
+  zuzuleinen = {
+      email = "andrey.boar@gmail.com";
+      name = "Andrei Boar";
+      github = "zuzuleinen";
+      githubId = 944919;
+  };
 }
diff --git a/pkgs/development/tools/build-managers/bob/default.nix b/pkgs/development/tools/build-managers/bob/default.nix
index 20e69b7438be..e122c1203e59 100644
--- a/pkgs/development/tools/build-managers/bob/default.nix
+++ b/pkgs/development/tools/build-managers/bob/default.nix
@@ -23,7 +23,7 @@ buildGoModule rec {
     homepage    = "https://bob.build";
     license     = licenses.asl20;
     platforms   = platforms.unix;
-    maintainers = [ "zuzuleinen" ];
+    maintainers = with maintainers; [ zuzuleinen ];
   };
 }
 
