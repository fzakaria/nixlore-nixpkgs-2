From: "Tormod Gjeitnes Hellen" <tormod.hellen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Upgrade Lapce to 0.2.7.
Date: Sat, 25 Mar 2023 00:41:01 +0000
Message-ID: <222975.patch.bc46ef46ddb1@nixpkgs.nixlore.dev>
In-Reply-To: <222975@nixpkgs.nixlore.dev>
References: <222975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222975/commits/bc46ef46ddb13f8825f9765be4508869bd9ca241
X-GitHub-Login: tormeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/lapce/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
index 765139a9c5c1..9dfa01a412f3 100644
--- a/pkgs/applications/editors/lapce/default.nix
+++ b/pkgs/applications/editors/lapce/default.nix
@@ -24,7 +24,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "lapce";
-  version = "0.2.5";
+  version = "0.2.7";
 
   src = fetchFromGitHub {
     owner = "lapce";
