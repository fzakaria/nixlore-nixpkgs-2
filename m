From: "Pavel Anpin" <pavel@anpin.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] codeium: 1.2.44 -> 1.2.64
Date: Mon, 29 May 2023 14:51:48 +0000
Message-ID: <234808.patch.5522d8380e85@nixpkgs.nixlore.dev>
In-Reply-To: <234808@nixpkgs.nixlore.dev>
References: <234808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234808/commits/5522d8380e852e4667e31ba860b69ee6f289e6a4
X-GitHub-Login: anpin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/codeium/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/codeium/default.nix b/pkgs/development/tools/codeium/default.nix
index 8844c3c957cb..c3e5dbc90bd5 100644
--- a/pkgs/development/tools/codeium/default.nix
+++ b/pkgs/development/tools/codeium/default.nix
@@ -4,14 +4,14 @@ let
   inherit (stdenv.hostPlatform) system;
   throwSystem = throw "Unsupported system: ${system}";
   pname = "codeium";
-  version = "1.2.44";
+  version = "1.2.64";
   bin = "$out/bin/codeium_language_server";
   name = "${pname}-${version}.gz";
   srcs = {
     x86_64-linux =  fetchurl {
       inherit name;
       url = "https://github.com/Exafunction/codeium/releases/download/language-server-v${version}/language_server_linux_x64.gz";
-      hash = "sha256-YptZzj+ZtMLk5d3/wDcEyKnV+DfhOeh/CeR+rGv0+Hg=";
+      hash = "sha256-3dTWFOelojNm8NjjE0PXIiXn/S3rKVXM5llv2nL/2u4=";
     };
     aarch64-linux =  fetchurl {
       inherit name;
