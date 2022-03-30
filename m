From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dtrx: 8.2.2 -> 8.3.0
Date: Wed, 30 Mar 2022 02:11:36 +0000
Message-ID: <166349.patch.96761582b961@nixpkgs.nixlore.dev>
In-Reply-To: <166349@nixpkgs.nixlore.dev>
References: <166349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166349/commits/96761582b9610dd2b1a36d35b6e4cc9646c68b1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/dtrx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/compression/dtrx/default.nix b/pkgs/tools/compression/dtrx/default.nix
index 98fc0befafbf..943fc4d10dab 100644
--- a/pkgs/tools/compression/dtrx/default.nix
+++ b/pkgs/tools/compression/dtrx/default.nix
@@ -21,13 +21,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "dtrx";
-  version = "8.2.2";
+  version = "8.3.0";
 
   src = fetchFromGitHub {
     owner = "dtrx-py";
     repo = "dtrx";
     rev = version;
-    sha256 = "sha256-thtBVGgKRYHOAFuxDvuFxcIHoyYAI58AiNCx4vuVXGs=";
+    sha256 = "sha256-XZSOzpsGQN8Yh/OxCMTMk0vgsl5CoXxV5opWWqlmU0U=";
   };
 
   postInstall =
