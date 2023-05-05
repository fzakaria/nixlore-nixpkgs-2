From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] srsran: fix version
Date: Fri, 05 May 2023 07:49:37 +0000
Message-ID: <230057.patch.663049c30229@nixpkgs.nixlore.dev>
In-Reply-To: <230057@nixpkgs.nixlore.dev>
References: <230057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230057/commits/663049c30229b24cbba610ef51c74cb46d17658a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/srsran/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/radio/srsran/default.nix b/pkgs/applications/radio/srsran/default.nix
index 265044d42824..10ad55ca3b21 100644
--- a/pkgs/applications/radio/srsran/default.nix
+++ b/pkgs/applications/radio/srsran/default.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation rec {
   pname = "srsran";
-  version = "23_04";
+  version = "23.04";
 
   src = fetchFromGitHub {
     owner = "srsran";
