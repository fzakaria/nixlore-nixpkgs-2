From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.backports-datetime-fromisoformat: 1.0.0 -> 2.0.0
Date: Sat, 26 Nov 2022 12:09:53 +0000
Message-ID: <203044.patch.beca28d81d27@nixpkgs.nixlore.dev>
In-Reply-To: <203044@nixpkgs.nixlore.dev>
References: <203044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203044/commits/beca28d81d27c18039c0ca4c2dcc68ed843eb624
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../backports-datetime-fromisoformat/default.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/backports-datetime-fromisoformat/default.nix b/pkgs/development/python-modules/backports-datetime-fromisoformat/default.nix
index 7db161b86110..da2a92d26e82 100644
--- a/pkgs/development/python-modules/backports-datetime-fromisoformat/default.nix
+++ b/pkgs/development/python-modules/backports-datetime-fromisoformat/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "backports-datetime-fromisoformat";
-  version = "1.0.0";
+  version = "2.0.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0p0gyhfqq6gssf3prsy0pcfq5w0wx2w3pcjqbwx3imvc92ls4xwm";
+    sha256 = "sha256-Gvqk1ZNHGjuamHXMm37fLfik8xdnnqZYqPj6JVU5zpA=";
   };
 
   # no tests in pypi package
