From: "Classix" <43107913+marcleonschulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update default.nix
Date: Sat, 05 Mar 2022 21:21:21 +0000
Message-ID: <162928.patch.d1c0491ec8ee@nixpkgs.nixlore.dev>
In-Reply-To: <162928@nixpkgs.nixlore.dev>
References: <162928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162928/commits/d1c0491ec8ee3fa979b5d58b36eb787e1267bb06
X-GitHub-Login: Tyrell04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/berry/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/berry/default.nix b/pkgs/applications/window-managers/berry/default.nix
index 29d3d8c5c6ab..7c62af4b190d 100644
--- a/pkgs/applications/window-managers/berry/default.nix
+++ b/pkgs/applications/window-managers/berry/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
     owner = "JLErvin";
     repo = pname;
     rev = version;
-    hash = "sha256-E1kjqSv2eylJ/9EGcxQrJ2P7VaehyUiirk0TxlPWSnM=";
+    sha256 = "1lzv7rh24y9af206xwnp1khwy57i22vsq7w7p63ikkhp8j3jkaz9";
   };
 
   nativeBuildInputs = [
