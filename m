From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fooyin: 0.16.0 -> 0.16.1
Date: Sat, 12 Dec 2026 22:32:27 +0000
Message-ID: <601559.patch.cfc7884807ab@nixpkgs.nixlore.dev>
In-Reply-To: <601559@nixpkgs.nixlore.dev>
References: <601559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601559/commits/cfc7884807abfa39f32f17ac68d025d9bc1b0c95
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fooyin/fooyin/releases/tag/v0.16.1
---
 pkgs/by-name/fo/fooyin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
index 994fe3a53b67..d22e26c7a7ac 100644
--- a/pkgs/by-name/fo/fooyin/package.nix
+++ b/pkgs/by-name/fo/fooyin/package.nix
@@ -40,13 +40,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fooyin";
-  version = "0.16.0";
+  version = "0.16.1";
 
   src = fetchFromGitHub {
     owner = "fooyin";
     repo = "fooyin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U+L1kJW3YqK2WWl5HErEKMqUYFXiHDaRV6g+ACyC3qA=";
+    hash = "sha256-9W619dwBnztCetrvuOeMnwKkPIwW5iuzw9s+Hf4f5Ms=";
   };
 
   __structuredAttrs = true;
