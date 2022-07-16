From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.patchelf: init at 0.14.5.0
Date: Sat, 16 Jul 2022 09:26:27 +0000
Message-ID: <181706.patch.39977192e216@nixpkgs.nixlore.dev>
In-Reply-To: <181706@nixpkgs.nixlore.dev>
References: <181706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181706/commits/39977192e216ab97b19ba9cc749cc3a2c65e053a
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6d16359d29f1..882e7f3cc3a5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6346,6 +6346,8 @@ in {
 
   patch = callPackage ../development/python-modules/patch { };
 
+  patchelf = callPackage ../development/python-modules/patchelf { };
+
   patch-ng = callPackage ../development/python-modules/patch-ng { };
 
   path = callPackage ../development/python-modules/path { };
