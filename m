From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] remove unnecessary import
Date: Thu, 15 Jun 2023 04:24:17 +0000
Message-ID: <237863.patch.ee84d4012c66@nixpkgs.nixlore.dev>
In-Reply-To: <237863@nixpkgs.nixlore.dev>
References: <237863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237863/commits/ee84d4012c66aa3985a1e100b3933814664437dc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix
index 0e7e9db434f7..45f556e3c355 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix
@@ -19,7 +19,7 @@ rec {
   # Contains source code and 256-byte hex0 binary seed.
   #
   src = builtins.fetchGit {
-    inherit (import ./bootstrap-sources.nix) name rev;
+    inherit name rev;
     url = "https://github.com/oriansj/stage0-posix";
     shallow = true;
   };
