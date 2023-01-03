From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] eiwd: 2.1-1 -> 2.2-1
Date: Tue, 03 Jan 2023 04:56:47 +0000
Message-ID: <208844.patch.83daf63e92ed@nixpkgs.nixlore.dev>
In-Reply-To: <208844@nixpkgs.nixlore.dev>
References: <208844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208844/commits/83daf63e92ed90f54f839c2768c8c91592715197
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/eiwd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/eiwd/default.nix b/pkgs/os-specific/linux/eiwd/default.nix
index 1c3fe9d8ff69..82e040b01d83 100644
--- a/pkgs/os-specific/linux/eiwd/default.nix
+++ b/pkgs/os-specific/linux/eiwd/default.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eiwd";
-  version = "2.1-1";
+  version = "2.2-1";
 
   src = fetchFromGitHub {
     owner = "illiliti";
     repo = "eiwd";
     rev = finalAttrs.version;
-    hash = "sha256-XnSpaCis6nxtkow9yma+pJmuq1m98VKp8tx82PhL/dQ=";
+    hash = "sha256-VrZnmOXGhIi7B76jPQx5v9yf4NVDzXJApr1dED3mvAk=";
     fetchSubmodules = true;
   };
 
