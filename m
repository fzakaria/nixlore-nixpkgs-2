From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] proj: Include patch name
Date: Wed, 10 Nov 2021 15:18:53 +0000
Message-ID: <145371.patch.24b42b90b56a@nixpkgs.nixlore.dev>
In-Reply-To: <145371@nixpkgs.nixlore.dev>
References: <145371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145371/commits/24b42b90b56a7a8de4f7d03df40ec381e95d2c47
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Scott <code@humanleg.org.uk>
---
 pkgs/development/libraries/proj/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
index 5a27e671db7a..42cda110419f 100644
--- a/pkgs/development/libraries/proj/default.nix
+++ b/pkgs/development/libraries/proj/default.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation rec {
   };
 
   patches = [ (fetchpatch {
+  name = "Make-CApi-test-cross-platform.patch";
       url = "https://github.com/OSGeo/PROJ/commit/ac113a8898cded7f5359f1edd3abc17a78eee9b4.patch";
       sha256 = "0gz2xa5nxzck5c0yr7cspv3kw4cz3fxb2yic76w7qfvxidi7z1s1";
     })
