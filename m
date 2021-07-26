From: "Gytis Ivaskevicius" <me@gytis.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix python2Packages.enum
Date: Mon, 26 Jul 2021 16:05:46 +0000
Message-ID: <131585.patch.cd331da5aa33@nixpkgs.nixlore.dev>
In-Reply-To: <131585@nixpkgs.nixlore.dev>
References: <131585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131585/commits/cd331da5aa33b1c7243f33c6209da4df345e7f0d
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python2-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index d19c5d9df948..d100cf26cee2 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -98,7 +98,7 @@ with self; with super; {
 #
 #  dulwich = callPackage ../development/python-modules/dulwich/0_19.nix { };
 #
-#  enum = callPackage ../development/python-modules/enum { };
+  enum = callPackage ../development/python-modules/enum { };
 #
 #  eventlib = callPackage ../development/python-modules/eventlib { };
 #
