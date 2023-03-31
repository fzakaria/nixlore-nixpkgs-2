From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] faiss.tests: format = "other" now required
Date: Fri, 31 Mar 2023 14:42:43 +0000
Message-ID: <224083.patch.416dba1bbc18@nixpkgs.nixlore.dev>
In-Reply-To: <224083@nixpkgs.nixlore.dev>
References: <224083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224083/commits/416dba1bbc1826abc793eb6c7a62e482e500fec1
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/science/math/faiss/tests.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/science/math/faiss/tests.nix b/pkgs/development/libraries/science/math/faiss/tests.nix
index fdc8d9259e27..bd38dbfe9e31 100644
--- a/pkgs/development/libraries/science/math/faiss/tests.nix
+++ b/pkgs/development/libraries/science/math/faiss/tests.nix
@@ -11,6 +11,8 @@ buildPythonPackage {
   pname = "faiss-pytest-suite";
   inherit (faiss) version;
 
+  format = "other";
+
   src = "${faiss.src}/tests";
 
   dontBuild = true;
