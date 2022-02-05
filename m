From: =?utf-8?q?=C3=81tila_Saraiva?= <atilasaraiva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Corrected dumb mistake of inserting my description inside another person metadata
Date: Sat, 05 Feb 2022 21:10:25 +0000
Message-ID: <158278.patch.cace07379f72@nixpkgs.nixlore.dev>
In-Reply-To: <158278@nixpkgs.nixlore.dev>
References: <158278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158278/commits/cace07379f726904601edac9ae2a4d342674129f
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b727110ac129..c9249b20d394 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13823,11 +13823,11 @@
       longkeyid = "rsa4096/0x1F81112D62A9ADCE";
       fingerprint = "3586 3350 BFEA C101 DB1A 4AF0 1F81 112D 62A9 ADCE";
     }];
-    atila = {
-      name = "Átila Saraiva";
-      email = "atilasaraiva@gmail.com";
-      github = "AtilaSaraiva";
-      githubId = 29521461;
-    };
+  };
+  atila = {
+    name = "Átila Saraiva";
+    email = "atilasaraiva@gmail.com";
+    github = "AtilaSaraiva";
+    githubId = 29521461;
   };
 }
