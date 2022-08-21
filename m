From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] solfege: replace deprecated gpl3 license by gpl3Only
Date: Sun, 21 Aug 2022 22:14:27 +0000
Message-ID: <187794.patch.840395628693@nixpkgs.nixlore.dev>
In-Reply-To: <187794@nixpkgs.nixlore.dev>
References: <187794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187794/commits/840395628693b5e8fae6f23ac78335b53b205ffd
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/solfege/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/solfege/default.nix b/pkgs/misc/solfege/default.nix
index c3c22ac8f159..c217337fffcb 100644
--- a/pkgs/misc/solfege/default.nix
+++ b/pkgs/misc/solfege/default.nix
@@ -41,7 +41,7 @@ buildPythonApplication rec {
   meta = with lib; {
     description = "Ear training program";
     homepage = "https://www.solfege.org/";
-    license = licenses.gpl3;
+    license = licenses.gpl3Only;
     platforms = platforms.linux;
     maintainers = with maintainers; [ bjornfor orivej ];
   };
