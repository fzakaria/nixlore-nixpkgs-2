From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] schildichat-{web,desktop}: meta with lib
Date: Mon, 12 Sep 2022 14:29:19 +0000
Message-ID: <190935.patch.9538d49b6f8a@nixpkgs.nixlore.dev>
In-Reply-To: <190935@nixpkgs.nixlore.dev>
References: <190935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190935/commits/9538d49b6f8aae4e10b9e6f0e825c15f6f409c19
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../instant-messengers/schildichat/schildichat-desktop.nix      | 2 +-
 .../instant-messengers/schildichat/schildichat-web.nix          | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/schildichat/schildichat-desktop.nix b/pkgs/applications/networking/instant-messengers/schildichat/schildichat-desktop.nix
index fcf0308da9f6..fe22c0ea85b0 100644
--- a/pkgs/applications/networking/instant-messengers/schildichat/schildichat-desktop.nix
+++ b/pkgs/applications/networking/instant-messengers/schildichat/schildichat-desktop.nix
@@ -120,7 +120,7 @@ stdenv.mkDerivation rec {
     description = "Matrix client / Element Desktop fork";
     homepage = "https://schildi.chat/";
     changelog = "https://github.com/SchildiChat/schildichat-desktop/releases";
-    maintainers = teams.matrix.members ++ with maintainers; [ kloenk ];
+    maintainers = teams.matrix.members ++ (with maintainers; [ kloenk ]);
     license = licenses.asl20;
     platforms = platforms.all;
   };
diff --git a/pkgs/applications/networking/instant-messengers/schildichat/schildichat-web.nix b/pkgs/applications/networking/instant-messengers/schildichat/schildichat-web.nix
index e27dd5ef4271..85fe70e28579 100644
--- a/pkgs/applications/networking/instant-messengers/schildichat/schildichat-web.nix
+++ b/pkgs/applications/networking/instant-messengers/schildichat/schildichat-web.nix
@@ -101,7 +101,7 @@ in stdenv.mkDerivation rec {
     description = "Matrix client / Element Web fork";
     homepage = "https://schildi.chat/";
     changelog = "https://github.com/SchildiChat/schildichat-desktop/releases";
-    maintainers = teams.matrix.members ++ with maintainers; [ kloenk ];
+    maintainers = teams.matrix.members ++ (with maintainers; [ kloenk ]);
     license = licenses.asl20;
     platforms = platforms.all;
   };
