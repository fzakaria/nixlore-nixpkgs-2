From: "Serval" <servalcat@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] v2ray: remove unnecessary buildInputs
Date: Sun, 11 Oct 2020 16:48:18 +0000
Message-ID: <100260.patch.7e1360501646@nixpkgs.nixlore.dev>
In-Reply-To: <100260@nixpkgs.nixlore.dev>
References: <100260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100260/commits/7e1360501646cdf334b578f8ec3b784c200c50db
X-GitHub-Login: servalcatty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/v2ray/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/networking/v2ray/default.nix b/pkgs/tools/networking/v2ray/default.nix
index c6183b6575e1..1165f0bd7e0b 100644
--- a/pkgs/tools/networking/v2ray/default.nix
+++ b/pkgs/tools/networking/v2ray/default.nix
@@ -64,7 +64,6 @@ let
 in runCommand "v2ray-${version}" {
   inherit version;
 
-  buildInputs = [ assetsDrv core ];
   nativeBuildInputs = [ makeWrapper ];
 
   meta = {
