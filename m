From: "Michael Thomas" <michaelhthomas@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] md-tangle: Update formatting & maintainers
Date: Fri, 09 Jul 2021 17:35:50 +0000
Message-ID: <129776.patch.aafffb7a6b11@nixpkgs.nixlore.dev>
In-Reply-To: <129776@nixpkgs.nixlore.dev>
References: <129776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129776/commits/aafffb7a6b1158829d8d7b73e59c13aa688c4e6a
X-GitHub-Login: michaelhthomas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/md-tangle/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/md-tangle/default.nix b/pkgs/development/tools/md-tangle/default.nix
index abf40c8bcd9a..0597b5ec9ef4 100644
--- a/pkgs/development/tools/md-tangle/default.nix
+++ b/pkgs/development/tools/md-tangle/default.nix
@@ -11,7 +11,7 @@ buildPythonApplication rec {
     owner = "joakimmj";
     repo = "md-tangle";
     rev = "v${version}";
-    sha256 = "1xsqbq7kbgq5r050b07ixfn5v0w61a8nwd9d0vbbyjqgc8i6m6c6"; # Fix
+    sha256 = "1xsqbq7kbgq5r050b07ixfn5v0w61a8nwd9d0vbbyjqgc8i6m6c6";
   };
 
   propagatedBuildInputs = [
@@ -22,6 +22,6 @@ buildPythonApplication rec {
     description = "Generates (\"tangles\") source code from Markdown documents";
     homepage = "https://github.com/joakimmj/md-tangle";
     license = licenses.mit;
-    maintainers = with maintainers; [ womfoo SuperSandro2000 ]; #fix this too
+    maintainers = with maintainers; [ michaelhthomas ];
   };
-}
\ No newline at end of file
+}
