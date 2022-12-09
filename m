From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cve-bin-tool: 3.1.1 -> 3.1.2
Date: Fri, 09 Dec 2022 19:53:40 +0000
Message-ID: <205362.patch.97457a7e080e@nixpkgs.nixlore.dev>
In-Reply-To: <205362@nixpkgs.nixlore.dev>
References: <205362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205362/commits/97457a7e080e4a50d46533232ccb16d6b1b8428e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/cve-bin-tool/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
index ac3771510c38..d36c706e444f 100644
--- a/pkgs/tools/security/cve-bin-tool/default.nix
+++ b/pkgs/tools/security/cve-bin-tool/default.nix
@@ -27,13 +27,13 @@
 }:
 buildPythonApplication rec {
   pname = "cve-bin-tool";
-  version = "3.1.1";
+  version = "3.1.2";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "cve-bin-tool";
-    rev = "v${version}";
-    sha256 = "0nz3ax3ldnrzk8694x0p743g5h2zply29ljpn21llbc7ca27zdv9";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-P2GhGQxa6Y8BmMqFHXSfmqN58E1FbXD9Ndwwr+upK8Q=";
   };
 
   # Wants to open a sqlite database, access the internet, etc
