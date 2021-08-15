From: "Keshav Kini" <keshav.kini@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] acl2: Fix typo in cleanup commands
Date: Sun, 15 Aug 2021 21:09:46 +0000
Message-ID: <134270.patch.e6a9fcd47c6b@nixpkgs.nixlore.dev>
In-Reply-To: <134270@nixpkgs.nixlore.dev>
References: <134270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134270/commits/e6a9fcd47c6bbaf23951946288088f8754e19b87
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/acl2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/acl2/default.nix b/pkgs/development/interpreters/acl2/default.nix
index 2d104e9fb4c4..9436cf58e427 100644
--- a/pkgs/development/interpreters/acl2/default.nix
+++ b/pkgs/development/interpreters/acl2/default.nix
@@ -98,7 +98,7 @@ in stdenv.mkDerivation rec {
 
     # Clean up some stuff to save space
     find -name '*@useless-runes.lsp' -execdir rm {} +  # saves ~1GB of space
-    find -name '*.cert.out' -execdir gz {} +           # saves ~400MB of space
+    find -name '*.cert.out' -execdir gzip {} +         # saves ~400MB of space
 
     popd
   '';
