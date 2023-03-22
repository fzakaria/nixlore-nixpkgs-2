From: "Victor Luft" <victor@luft.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lapce: 0.2.5 -> 0.2.7
Date: Wed, 22 Mar 2023 18:23:21 +0000
Message-ID: <222583.patch.13ce212b4ff6@nixpkgs.nixlore.dev>
In-Reply-To: <222583@nixpkgs.nixlore.dev>
References: <222583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222583/commits/13ce212b4ff6c93a21573ad38a7d5d9cdd397eb2
X-GitHub-Login: victorluft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/lapce/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
index 765139a9c5c1..35162881682c 100644
--- a/pkgs/applications/editors/lapce/default.nix
+++ b/pkgs/applications/editors/lapce/default.nix
@@ -24,16 +24,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "lapce";
-  version = "0.2.5";
+  version = "0.2.7";
 
   src = fetchFromGitHub {
     owner = "lapce";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-WFFn1l7d70x5v6jo5m+Thq1WoZjY7f8Lvr3U473xx48=";
+    sha256 = "sha256-xq/xLoVvETGp+Yxlh3wbg74R+U9eqjFOKJyt/AUybvU=";
   };
 
-  cargoSha256 = "sha256-9e0pUztrIL5HGHrS2pHA1hkH2v24AEQ2RiogLRAxyeo=";
+  cargoSha256 = "sha256-l828Yk369juA7xar/Prlt3t4DWDmub3bb+xDNDVLCr8=";
 
   nativeBuildInputs = [
     cmake
