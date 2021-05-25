From: "wearemnr" <wearemnr@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] maintainer-list.nix: Removed whitespaces
Date: Tue, 25 May 2021 15:26:04 +0000
Message-ID: <124393.patch.60777374f110@nixpkgs.nixlore.dev>
In-Reply-To: <124393@nixpkgs.nixlore.dev>
References: <124393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124393/commits/60777374f110c9c1ab7bbe806082997a8d90bd86
X-GitHub-Login: wearemnr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4bf58393df30..baaec2ef0b1a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11557,6 +11557,7 @@
     github = "zupo";
     githubId = 311580;
   };
+<<<<<<< HEAD
    wearemnr = {                                                                     
      name = "wearemnr"; 
      email = "wearemnr@pm.me";
@@ -11566,4 +11567,15 @@
        longkeyid = "rsa4096/0x57ACCBC2EF186569";
        fingerprint = "8446 8A86 646F CEAA 9FA2  B823 57AC CBC2 EF18 6569";
      }];
+=======
+  wearemnr = {                                                                     
+    name = "wearemnr"; 
+    email = "wearemnr@pm.me";
+    github = "wearemnr";        
+    githubId = 84216991;
+    keys = [{
+      longkeyid = "rsa4096/0x57ACCBC2EF186569";
+      fingerprint = "8446 8A86 646F CEAA 9FA2  B823 57AC CBC2 EF18 6569";
+    }];
+>>>>>>> 6c60eaa2 (maintainer-list.nix: Removed whitespaces)
 }
