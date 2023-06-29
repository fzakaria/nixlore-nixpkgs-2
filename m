From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxwave: 0.1.3 -> 0.1.4
Date: Thu, 29 Jun 2023 18:27:03 +0000
Message-ID: <240578.patch.4d521ebc2afb@nixpkgs.nixlore.dev>
In-Reply-To: <240578@nixpkgs.nixlore.dev>
References: <240578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240578/commits/4d521ebc2afb76ba547baec476b4ecf594aaf333
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/orhun/linuxwave/compare/v0.1.3...v0.1.4

Changelog: https://github.com/orhun/linuxwave/blob/v0.1.4/CHANGELOG.md
---
 pkgs/tools/audio/linuxwave/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/audio/linuxwave/default.nix b/pkgs/tools/audio/linuxwave/default.nix
index 6c3d6ce2f1b7..0b8bcc6ca331 100644
--- a/pkgs/tools/audio/linuxwave/default.nix
+++ b/pkgs/tools/audio/linuxwave/default.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation rec {
   pname = "linuxwave";
-  version = "0.1.3";
+  version = "0.1.4";
 
   src = fetchFromGitHub {
     owner = "orhun";
     repo = "linuxwave";
     rev = "v${version}";
-    hash = "sha256-e+QTteyHAyYmU4vb86Ju92DxNFFX01g/rsViNI5ba1s=";
+    hash = "sha256-JWVQSMJNtZvs8Yg8bUM6Sb9YMt8KGElunQVIK2mUrhE=";
     fetchSubmodules = true;
   };
 
