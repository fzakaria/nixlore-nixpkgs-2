From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] manrope: update homepage
Date: Sun, 02 Apr 2023 03:50:49 +0000
Message-ID: <224314.patch.c56d5b4ec4d5@nixpkgs.nixlore.dev>
In-Reply-To: <224314@nixpkgs.nixlore.dev>
References: <224314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224314/commits/c56d5b4ec4d50a7199658a159a6f1a1bc499836a
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/manrope/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/manrope/default.nix b/pkgs/data/fonts/manrope/default.nix
index 3f8978b08140..e42d7879af74 100644
--- a/pkgs/data/fonts/manrope/default.nix
+++ b/pkgs/data/fonts/manrope/default.nix
@@ -28,7 +28,7 @@ stdenvNoCC.mkDerivation rec {
 
   meta = with lib; {
     description = "Open-source modern sans-serif font family";
-    homepage = "https://github.com/sharanda/manrope";
+    homepage = "https://www.gent.media/manrope";
     license = licenses.ofl;
     platforms = platforms.all;
     maintainers = with maintainers; [ dtzWill ];
