From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/development/python-modules/pybtex/default.nix
Date: Wed, 21 Jul 2021 14:30:16 +0000
Message-ID: <130944.patch.4ddea51be2fc@nixpkgs.nixlore.dev>
In-Reply-To: <130944@nixpkgs.nixlore.dev>
References: <130944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130944/commits/4ddea51be2fc39479dd4eed2512245500aba14b7
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybtex/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pybtex/default.nix b/pkgs/development/python-modules/pybtex/default.nix
index 624303656191..2e178163c105 100644
--- a/pkgs/development/python-modules/pybtex/default.nix
+++ b/pkgs/development/python-modules/pybtex/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage rec {
   pname = "pybtex";
 
   doCheck = false;
+  pythonImportsCheck = [ "pybtex" ];
+
   propagatedBuildInputs = [
     latexcodec
     pyyaml
