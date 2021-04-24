From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] Remove warning from kdeApplications alias
Date: Sat, 24 Apr 2021 11:01:53 +0000
Message-ID: <120514.patch.d7d787f2a65f@nixpkgs.nixlore.dev>
In-Reply-To: <120514@nixpkgs.nixlore.dev>
References: <120514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120514/commits/d7d787f2a65f35079ec66e83db703af8fbe4c382
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/qt5-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index b2dea3e51aec..90d23b0b65ff 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -48,7 +48,7 @@ in (kdeFrameworks // plasma5 // plasma5.thirdParty // kdeGear // qt5 // {
   inherit kdeFrameworks plasma5 kdeGear qt5;
 
   # Alias for backwards compatibility. Added 2021-05-07.
-  kdeApplications = lib.warn "kdeApplications was renamed to kdeGear" kdeGear;
+  kdeApplications = kdeGear;
 
   ### LIBRARIES
 
