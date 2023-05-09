From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cryptoparser: 0.8.4 -> 0.9.0
Date: Tue, 09 May 2023 14:37:26 +0000
Message-ID: <230883.patch.bc46984f7e1e@nixpkgs.nixlore.dev>
In-Reply-To: <230883@nixpkgs.nixlore.dev>
References: <230883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230883/commits/bc46984f7e1e3ca7c155c083707664f29ec65eae
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cryptoparser/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cryptoparser/default.nix b/pkgs/development/python-modules/cryptoparser/default.nix
index afbbe513b21b..c234975aaf77 100644
--- a/pkgs/development/python-modules/cryptoparser/default.nix
+++ b/pkgs/development/python-modules/cryptoparser/default.nix
@@ -9,11 +9,11 @@
 
 buildPythonPackage rec {
   pname = "cryptoparser";
-  version = "0.8.4";
+  version = "0.9.0";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Sn4sfzu1Y1gC+4K9WdiZW92cYuVbUsBXcNbNQOv0BRw=";
+    hash = "sha256-RsMqUrzeBA8yUOpokNTOKIr7E3huC6KzeBeldgs7txg=";
   };
 
   propagatedBuildInputs = [
