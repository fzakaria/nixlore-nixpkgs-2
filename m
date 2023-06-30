From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muffet: 2.9.1 -> 2.9.2
Date: Fri, 30 Jun 2023 02:53:56 +0000
Message-ID: <240638.patch.2faf7f5770ab@nixpkgs.nixlore.dev>
In-Reply-To: <240638@nixpkgs.nixlore.dev>
References: <240638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240638/commits/2faf7f5770abc4d9a2a796df88e25d63aba9bcb8
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/raviqqe/muffet/compare/v2.9.1...v2.9.2

Changelog: https://github.com/raviqqe/muffet/releases/tag/v2.9.2
---
 pkgs/tools/networking/muffet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/muffet/default.nix b/pkgs/tools/networking/muffet/default.nix
index 627771a909fe..19458f6461bb 100644
--- a/pkgs/tools/networking/muffet/default.nix
+++ b/pkgs/tools/networking/muffet/default.nix
@@ -5,13 +5,13 @@
 
 buildGoModule rec {
   pname = "muffet";
-  version = "2.9.1";
+  version = "2.9.2";
 
   src = fetchFromGitHub {
     owner = "raviqqe";
     repo = "muffet";
     rev = "v${version}";
-    hash = "sha256-68M/c1qA1JcW2usGMmlKSZRYtFSxn6zHanFepljlw9Q=";
+    hash = "sha256-M+yId2cNTO1n+E0UmMJK7aLmeDdXnI3McqTxL5EvB+A=";
   };
 
   vendorHash = "sha256-NTQlhLlSPh9+Il08T9I2qc+BqIo9RniOFG9Dgeez1QA=";
