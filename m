From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] eiwd: 2.2-1 -> 2.3-1
Date: Tue, 03 Jan 2023 04:56:48 +0000
Message-ID: <208844.patch.a4a6133c1dd0@nixpkgs.nixlore.dev>
In-Reply-To: <208844@nixpkgs.nixlore.dev>
References: <208844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208844/commits/a4a6133c1dd058263ee3e8b775ac19bfcc912616
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/eiwd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/eiwd/default.nix b/pkgs/os-specific/linux/eiwd/default.nix
index 82e040b01d83..eabcb4d24d93 100644
--- a/pkgs/os-specific/linux/eiwd/default.nix
+++ b/pkgs/os-specific/linux/eiwd/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eiwd";
-  version = "2.2-1";
+  version = "2.3-1";
 
   src = fetchFromGitHub {
     owner = "illiliti";
     repo = "eiwd";
     rev = finalAttrs.version;
-    hash = "sha256-VrZnmOXGhIi7B76jPQx5v9yf4NVDzXJApr1dED3mvAk=";
+    hash = "sha256-chWsIquLoN7SSVuwQq996n+05cYP3vSivTRCE+uVcHg=";
     fetchSubmodules = true;
   };
 
