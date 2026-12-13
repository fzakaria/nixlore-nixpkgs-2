From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mtail: 3.4.23 -> 3.5.0
Date: Sun, 13 Dec 2026 02:20:25 +0000
Message-ID: <601638.patch.def802e438e4@nixpkgs.nixlore.dev>
In-Reply-To: <601638@nixpkgs.nixlore.dev>
References: <601638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601638/commits/def802e438e450b17dd216f3f8ece8f6abb44491
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mt/mtail/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mt/mtail/package.nix b/pkgs/by-name/mt/mtail/package.nix
index 4b1f892fc647..7a281085096a 100644
--- a/pkgs/by-name/mt/mtail/package.nix
+++ b/pkgs/by-name/mt/mtail/package.nix
@@ -8,18 +8,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "mtail";
-  version = "3.4.23";
+  version = "3.5.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jaqx0r";
     repo = "mtail";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xhHglNHNIs51Au79D0H1GG/EIuT6dJkbQT4dzcrGLsU=";
+    hash = "sha256-2GG6brbUXkpKApNhTavJJj/TQ0GNaj8QlyFTeAUtWqs=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-ktnNt/Rym+dPTula8RpDTLG5G4zfsgOvNWj/6Jf+PwY=";
+  vendorHash = "sha256-r0R9QfuJZezeMFA+p3jkO+QYNpXwFzzbRLigaPqT1c4=";
 
   nativeBuildInputs = [
     gotools # goyacc
