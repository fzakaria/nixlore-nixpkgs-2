From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gallia: relax argcomplete constraint
Date: Tue, 16 May 2023 10:22:04 +0000
Message-ID: <232205.patch.743362cdded4@nixpkgs.nixlore.dev>
In-Reply-To: <232205@nixpkgs.nixlore.dev>
References: <232205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232205/commits/743362cdded4e92f37d65ba6b0036c7a5b048d50
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gallia/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/gallia/default.nix b/pkgs/tools/security/gallia/default.nix
index 715f9fe885e0..bb62b9403cff 100644
--- a/pkgs/tools/security/gallia/default.nix
+++ b/pkgs/tools/security/gallia/default.nix
@@ -19,6 +19,7 @@ python3.pkgs.buildPythonApplication rec {
 
   pythonRelaxDeps = [
     "aiofiles"
+    "argcomplete"
     "msgspec"
   ];
 
