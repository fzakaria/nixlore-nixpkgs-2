From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flatbuffers: 25.12.19 -> 26.12.11
Date: Wed, 25 Feb 2026 03:29:09 +0000
Message-ID: <493897.patch.24001c0c08bf@nixpkgs.nixlore.dev>
In-Reply-To: <493897@nixpkgs.nixlore.dev>
References: <493897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493897/commits/24001c0c08bff105361d8d42cd426fdd99f0aa6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatbuffers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flatbuffers/package.nix b/pkgs/by-name/fl/flatbuffers/package.nix
index 4ab64ae642ab..3585e9444c08 100644
--- a/pkgs/by-name/fl/flatbuffers/package.nix
+++ b/pkgs/by-name/fl/flatbuffers/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation rec {
   pname = "flatbuffers";
-  version = "25.12.19";
+  version = "26.12.11";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "flatbuffers";
     tag = "v${version}";
-    hash = "sha256-I4PthsQOOV8tsi5uRYudyqBPcbE+ZH8Q9j0Ms4HP9Ec=";
+    hash = "sha256-4sICQ8gQSXNVt3MEyC/NGv6kYfM6Ep09g4Asc3K3I1Q=";
   };
 
   nativeBuildInputs = [
