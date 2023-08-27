From: "Nadim Kobeissi" <nadim@symbolic.software>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mcontrolcenter: add nadimkobeissi as maintainer
Date: Sun, 27 Aug 2023 17:20:21 +0000
Message-ID: <251816.patch.78b494c6a154@nixpkgs.nixlore.dev>
In-Reply-To: <251816@nixpkgs.nixlore.dev>
References: <251816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251816/commits/78b494c6a1549ff0871c99629f2633a51111ad88
X-GitHub-Login: nadimkobeissi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                      | 7 +++++++
 pkgs/os-specific/linux/mcontrolcenter/derivation.nix | 2 +-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f61c89ec544a9..be54c66494055 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11931,6 +11931,13 @@
       fingerprint = "9E6A 25F2 C1F2 9D76 ED00  1932 1261 173A 01E1 0298";
     }];
   };
+  nadimkobeissi = {
+    name = "Nadim Kobeissi";
+    email = "nadim@symbolic.software";
+    github = "nadimkobeissi";
+    githubId = 9953;
+    matrix = "@nadimkobeissi:matrix.org";
+  };
   nadrieril = {
     email = "nadrieril@gmail.com";
     github = "Nadrieril";
diff --git a/pkgs/os-specific/linux/mcontrolcenter/derivation.nix b/pkgs/os-specific/linux/mcontrolcenter/derivation.nix
index 545ed1354bf54..15825b8132551 100644
--- a/pkgs/os-specific/linux/mcontrolcenter/derivation.nix
+++ b/pkgs/os-specific/linux/mcontrolcenter/derivation.nix
@@ -57,6 +57,6 @@ stdenv.mkDerivation (finalAttrs: rec {
     description = "An application that allows you to change the settings of MSI laptops running Linux.";
     licencse = licenses.gpl3;
     platforms = with platforms; linux;
-    # maintainers = [ maintainers.nadimkobeissi ];
+    maintainers = [ maintainers.nadimkobeissi ];
   };
 })
