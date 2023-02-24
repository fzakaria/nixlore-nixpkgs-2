From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python310Packages.rebulk: add changelog to meta
Date: Fri, 24 Feb 2023 03:05:00 +0000
Message-ID: <217955.patch.80cfa1ecef18@nixpkgs.nixlore.dev>
In-Reply-To: <217955@nixpkgs.nixlore.dev>
References: <217955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217955/commits/80cfa1ecef185e6465a935a810f9b85a6e068d6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rebulk/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/rebulk/default.nix b/pkgs/development/python-modules/rebulk/default.nix
index cfd1b83d0633..49f12b9753c5 100644
--- a/pkgs/development/python-modules/rebulk/default.nix
+++ b/pkgs/development/python-modules/rebulk/default.nix
@@ -15,8 +15,10 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ six regex ];
 
   meta = with lib; {
+    description = "Advanced string matching from simple patterns";
     homepage = "https://github.com/Toilal/rebulk/";
+    changelog = "https://github.com/Toilal/rebulk/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
-    description = "Advanced string matching from simple patterns";
+    maintainers = with maintainers; [ ];
   };
 }
