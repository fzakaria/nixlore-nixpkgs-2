From: "quasigod-io" <quasigod-io@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grapejuice: 5.2.2 -> 5.5.4
Date: Mon, 29 Aug 2022 02:26:25 +0000
Message-ID: <188757.patch.289ace3de1ec@nixpkgs.nixlore.dev>
In-Reply-To: <188757@nixpkgs.nixlore.dev>
References: <188757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188757/commits/289ace3de1ec233ba5adfa0077ce0cbddbf40e8e
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/grapejuice/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/grapejuice/default.nix b/pkgs/games/grapejuice/default.nix
index 24835f604ae3..8f621ff7fe48 100644
--- a/pkgs/games/grapejuice/default.nix
+++ b/pkgs/games/grapejuice/default.nix
@@ -18,13 +18,13 @@
 
 python3Packages.buildPythonApplication rec  {
   pname = "grapejuice";
-  version = "5.2.2";
+  version = "5.5.4";
 
   src = fetchFromGitLab {
     owner = "BrinkerVII";
     repo = "grapejuice";
     rev = "v${version}";
-    sha256 = "sha256-YEAYoZF1Lf0ykB13cuRf5sOR1HIxwdcibyJLgP3g4Jk=";
+    sha256 = "sha256-y4J0589FgNahRmoPkVtHYtc6/OIfUi9bhz6BZrSeWVI=";
   };
 
   nativeBuildInputs = [
