From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.brotli: Fix fetch hash
Date: Thu, 03 Feb 2022 21:11:05 +0000
Message-ID: <158043.patch.4b27fdfa3d68@nixpkgs.nixlore.dev>
In-Reply-To: <158043@nixpkgs.nixlore.dev>
References: <158043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158043/commits/4b27fdfa3d68333237f09672416cb49734b77f63
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

11df41199ba8a1497d8530dbf478ef10147a93bb changed how git fetches are
done, which changed some packages' fetch hashes.
---
 pkgs/development/python-modules/brotli/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/brotli/default.nix b/pkgs/development/python-modules/brotli/default.nix
index 0556c5b4e2a2..318da6ee33c4 100644
--- a/pkgs/development/python-modules/brotli/default.nix
+++ b/pkgs/development/python-modules/brotli/default.nix
@@ -12,7 +12,7 @@ buildPythonPackage rec {
     owner = "google";
     repo = pname;
     rev = "v${version}";
-    sha256 = "1rdp9rx197q467ixp53g4cgc3jbsdaxr62pz0a8ayv2lvm944azh";
+    sha256 = "sha256-AnhOM1mtiMf3ryly+jiTYOAGhyDSoDvjC3Fp+F4StEU=";
     # for some reason, the test data isn't captured in releases, force a git checkout
     deepClone = true;
   };
