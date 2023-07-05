From: "exploitoverload" <me@exploitoverload.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix whitespace
Date: Wed, 05 Jul 2023 17:48:54 +0000
Message-ID: <241726.patch.41d6b1381871@nixpkgs.nixlore.dev>
In-Reply-To: <241726@nixpkgs.nixlore.dev>
References: <241726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241726/commits/41d6b13818719ac9b3cee1b4158b369ca3831e73
X-GitHub-Login: exploitoverload
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/bloodhound-python/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/security/bloodhound-python/default.nix b/pkgs/tools/security/bloodhound-python/default.nix
index ba06679b5f00..56d2ad77820b 100644
--- a/pkgs/tools/security/bloodhound-python/default.nix
+++ b/pkgs/tools/security/bloodhound-python/default.nix
@@ -22,7 +22,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = with lib; {
       description = "Python based ingestor for BloodHound, based on Impacket.";
       homepage = "https://github.com/fox-it/BloodHound.py";
-      platforms = [ "x86_64-linux" ]; 
+      platforms = [ "x86_64-linux" ];
       license = licenses.mit;
       maintainers = with maintainers; [ exploitoverload ];
     };
