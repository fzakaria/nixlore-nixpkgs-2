From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hyfetch: remove unneeded postPatch
Date: Sat, 13 Aug 2022 23:46:16 +0000
Message-ID: <186542.patch.e4f2c0b0c2c9@nixpkgs.nixlore.dev>
In-Reply-To: <186542@nixpkgs.nixlore.dev>
References: <186542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186542/commits/e4f2c0b0c2c92b3589691f6a9d6d452d0badbbfa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hyfetch/default.nix | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/tools/misc/hyfetch/default.nix b/pkgs/tools/misc/hyfetch/default.nix
index 59ecf3ff54c6..ec64cc56d1eb 100644
--- a/pkgs/tools/misc/hyfetch/default.nix
+++ b/pkgs/tools/misc/hyfetch/default.nix
@@ -11,11 +11,6 @@ buildPythonPackage rec {
     sha256 = "sha256-15FeW3yaM7eUJ1O20H/bQquDRAsRWTJMzkzQ5Kv1ezE=";
   };
 
-  # TODO: Remove with next release bump since it has been fixed upstream (hykilpikonna/hyfetch@d797a8c)
-  postPatch = ''
-    chmod +x neofetch
-  '';
-
   propagatedBuildInputs = [
     typing-extensions
     setuptools
