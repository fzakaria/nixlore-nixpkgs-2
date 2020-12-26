From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/40] kpmcore: specify "pname" instead of "name"
Date: Sat, 26 Dec 2020 21:04:44 +0000
Message-ID: <107666.patch.196a468dd28b@nixpkgs.nixlore.dev>
In-Reply-To: <107666@nixpkgs.nixlore.dev>
References: <107666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107666/commits/196a468dd28be3763ecd98202d01741b22d2b0ac
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/kpmcore/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/kde/kpmcore/default.nix b/pkgs/applications/kde/kpmcore/default.nix
index e5f4f72611a5..abe2ee7042e7 100644
--- a/pkgs/applications/kde/kpmcore/default.nix
+++ b/pkgs/applications/kde/kpmcore/default.nix
@@ -7,7 +7,7 @@
 }:
 
 mkDerivation {
-  name = "kpmcore";
+  pname = "kpmcore";
   buildInputs = [
     qtbase
     libatasmart
