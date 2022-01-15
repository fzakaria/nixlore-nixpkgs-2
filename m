From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/security/rucredstash/default.nix
Date: Sat, 15 Jan 2022 17:43:39 +0000
Message-ID: <155135.patch.424e937b7bd8@nixpkgs.nixlore.dev>
In-Reply-To: <155135@nixpkgs.nixlore.dev>
References: <155135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155135/commits/424e937b7bd82884d287c02a5f7b49f9b3791324
X-GitHub-Login: psibi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/rucredstash/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/security/rucredstash/default.nix b/pkgs/tools/security/rucredstash/default.nix
index dd4a056ccfd7..14ecfa085fbd 100644
--- a/pkgs/tools/security/rucredstash/default.nix
+++ b/pkgs/tools/security/rucredstash/default.nix
@@ -22,8 +22,7 @@ rustPlatform.buildRustPackage rec {
   cargoSha256 = "0qnfrwpdvjksc97iiwn1r6fyqaqn0q3ckbdzswf9flvwshqzb6ih";
 
   meta = with lib; {
-    description =
-      "Rust port for credstash. Manages credentials securely in AWS cloud";
+    description = "Rust port for credstash. Manages credentials securely in AWS cloud";
     homepage = "https://github.com/psibi/rucredstash";
     license = licenses.mit;
     maintainers = with maintainers; [ psibi ];
