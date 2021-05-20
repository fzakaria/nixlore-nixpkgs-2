From: "Felix Yan" <felixonmars@archlinux.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Correct a typo in python-modules/mox3
Date: Thu, 20 May 2021 18:11:17 +0000
Message-ID: <123818.patch.748510839646@nixpkgs.nixlore.dev>
In-Reply-To: <123818@nixpkgs.nixlore.dev>
References: <123818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123818/commits/748510839646d6f8bc83d48b52251643e4f2eb3a
X-GitHub-Login: felixonmars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mox3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mox3/default.nix b/pkgs/development/python-modules/mox3/default.nix
index 1883c9c8c011..593d845ad866 100644
--- a/pkgs/development/python-modules/mox3/default.nix
+++ b/pkgs/development/python-modules/mox3/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   buildInputs = [ subunit testrepository testtools six ];
   propagatedBuildInputs = [ pbr fixtures ];
 
-  # Disabling as several tests depdencies are missing:
+  # Disabling as several tests dependencies are missing:
   # https://opendev.org/openstack/mox3/src/branch/master/test-requirements.txt
   doCheck = false;
 
