From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.spglib: 1.16.5 -> 2.0.0
Date: Thu, 18 Aug 2022 03:28:13 +0000
Message-ID: <187212.patch.f9a66f3fb85d@nixpkgs.nixlore.dev>
In-Reply-To: <187212@nixpkgs.nixlore.dev>
References: <187212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187212/commits/f9a66f3fb85d04dd10ec6b0718d1bde7dbe00798
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spglib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/spglib/default.nix b/pkgs/development/python-modules/spglib/default.nix
index d317f11dea42..7bbfe21be6f8 100644
--- a/pkgs/development/python-modules/spglib/default.nix
+++ b/pkgs/development/python-modules/spglib/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "spglib";
-  version = "1.16.5";
+  version = "2.0.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-Lqzv1TzGRLqakMRoH9bJNLa92BjBE9fzGZBOB41dq5M=";
+    sha256 = "sha256-y71eHWCWV3xYsvpHpepPQzoZMuW8HNG2keo4fBsumXQ=";
   };
 
   propagatedBuildInputs = [ numpy ];
