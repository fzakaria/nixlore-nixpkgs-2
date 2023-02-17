From: "Alexandre Brenner" <67114640+0poss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] dynamorio : update license
Date: Fri, 17 Feb 2023 11:39:12 +0000
Message-ID: <216783.patch.88fd085bede8@nixpkgs.nixlore.dev>
In-Reply-To: <216783@nixpkgs.nixlore.dev>
References: <216783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216783/commits/88fd085bede85229813ae4cea4788cd708e18654
X-GitHub-Login: 0poss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/dynamorio/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/dynamorio/default.nix b/pkgs/tools/security/dynamorio/default.nix
index 63db9d10ffd2..c62fbfa4bc91 100644
--- a/pkgs/tools/security/dynamorio/default.nix
+++ b/pkgs/tools/security/dynamorio/default.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Dynamic Instrumentation Tool Platform";
     homepage = "https://dynamorio.org/";
+    license = licenses.bsd3;
     maintainers = with maintainers; [ oposs ];
   };
 }
