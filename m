From: "Flakebi" <flakebi@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] salt: 3001.6 -> 3001.7
Date: Tue, 23 Mar 2021 18:48:24 +0000
Message-ID: <117393.patch.79d0fa496784@nixpkgs.nixlore.dev>
In-Reply-To: <117393@nixpkgs.nixlore.dev>
References: <117393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117393/commits/79d0fa4967847cda6809faa35c0435a92fcc8b0c
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/salt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/salt/default.nix b/pkgs/tools/admin/salt/default.nix
index 881afb8bce65..684b4b7a9c52 100644
--- a/pkgs/tools/admin/salt/default.nix
+++ b/pkgs/tools/admin/salt/default.nix
@@ -7,11 +7,11 @@
 }:
 python3.pkgs.buildPythonApplication rec {
   pname = "salt";
-  version = "3001.6";
+  version = "3001.7";
 
   src = python3.pkgs.fetchPypi {
     inherit pname version;
-    sha256 = "Eyl8A80WEYRRpUCpAXyG57FamQzeXed8rVrF+gpaZgw=";
+    sha256 = "TtXK3xlNV9igs3EcaLr0RNjXOYUEB3UOWLxkTYyZSZU=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
