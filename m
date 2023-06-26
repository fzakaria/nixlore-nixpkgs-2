From: "nyanotech" <nyanotechnology@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] proxmark3-rrg: update website, license
Date: Mon, 26 Jun 2023 12:22:47 +0000
Message-ID: <239919.patch.1b2e5d8ad67e@nixpkgs.nixlore.dev>
In-Reply-To: <239919@nixpkgs.nixlore.dev>
References: <239919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239919/commits/1b2e5d8ad67eecb84f6b076929b504d88419513d
X-GitHub-Login: nyanotech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/proxmark3/proxmark3-rrg.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/proxmark3/proxmark3-rrg.nix b/pkgs/tools/security/proxmark3/proxmark3-rrg.nix
index 59b2ee8f253a..2fbdc6b083c6 100644
--- a/pkgs/tools/security/proxmark3/proxmark3-rrg.nix
+++ b/pkgs/tools/security/proxmark3/proxmark3-rrg.nix
@@ -78,8 +78,8 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Client for proxmark3, powerful general purpose RFID tool";
-    homepage = "https://rfidresearchgroup.com/";
-    license = licenses.gpl2Plus;
+    homepage = "https://github.com/RfidResearchGroup/proxmark3";
+    license = licenses.gpl3Plus;
     maintainers = with maintainers; [ nyanotech emilytrau ];
     platforms = platforms.unix;
   };
