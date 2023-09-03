From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atlas: 0.13.3 -> 0.14.0
Date: Sun, 03 Sep 2023 18:25:15 +0000
Message-ID: <253164.patch.814ebba0d45f@nixpkgs.nixlore.dev>
In-Reply-To: <253164@nixpkgs.nixlore.dev>
References: <253164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253164/commits/814ebba0d45f7f5f6dabfb10b8c75ae8cb44c3f6
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ariga/atlas/compare/v0.13.3...v0.14.0

Changelog: https://github.com/ariga/atlas/releases/tag/v0.14.0
---
 pkgs/development/tools/database/atlas/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/database/atlas/default.nix b/pkgs/development/tools/database/atlas/default.nix
index f17313ec3a0c5..ee5d4f89d63e9 100644
--- a/pkgs/development/tools/database/atlas/default.nix
+++ b/pkgs/development/tools/database/atlas/default.nix
@@ -2,18 +2,18 @@
 
 buildGoModule rec {
   pname = "atlas";
-  version = "0.13.3";
+  version = "0.14.0";
 
   src = fetchFromGitHub {
     owner = "ariga";
     repo = "atlas";
     rev = "v${version}";
-    hash = "sha256-mnLrmsKFDpjTHyOgOeL/YsWcTfbKgv/M+phJSMFQReU=";
+    hash = "sha256-6Y6b8BBfCErbKJqhR7zhltbysibUlY7KAyZe7g5mRxQ=";
   };
 
   modRoot = "cmd/atlas";
 
-  vendorHash = "sha256-Xi0N3lU/gqmkqJcJeQqkKr0rcbad6cIclhq4t6DCTZI=";
+  vendorHash = "sha256-1Hhl2TzJWWXk4du9nbJTPXdYuss4TWfUIOw2DaAJQis=";
 
   nativeBuildInputs = [ installShellFiles ];
 
