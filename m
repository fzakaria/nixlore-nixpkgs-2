From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sx-go: remove line break
Date: Sat, 17 Sep 2022 03:05:07 +0000
Message-ID: <191596.patch.af69c8a3ad53@nixpkgs.nixlore.dev>
In-Reply-To: <191596@nixpkgs.nixlore.dev>
References: <191596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191596/commits/af69c8a3ad53b19813a6d5bca8973fd7b52b174d
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/sx-go/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/tools/security/sx-go/default.nix b/pkgs/tools/security/sx-go/default.nix
index 626851b1824f..1df508386208 100644
--- a/pkgs/tools/security/sx-go/default.nix
+++ b/pkgs/tools/security/sx-go/default.nix
@@ -20,8 +20,7 @@ buildGoModule rec {
   vendorSha256 = "sha256-TWRMNt6x8zuvhP1nz4R6IVCX+9HityvVpzxRhDiMyO4=";
 
   patches = [
-    # Fix darwin builds:
-    #   https://github.com/v-byte-cpu/sx/pull/120
+    # Fix darwin builds: https://github.com/v-byte-cpu/sx/pull/120
     (fetchpatch {
       name = "non-linux-method-signature.patch";
       url = "https://github.com/v-byte-cpu/sx/commit/56457bfaa49eb6fbb7a33d7092d9c636b9c85895.patch";
