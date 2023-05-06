From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xc: 0.4.0 -> 0.4.1
Date: Sat, 06 May 2023 13:30:12 +0000
Message-ID: <230339.patch.e195435fa64a@nixpkgs.nixlore.dev>
In-Reply-To: <230339@nixpkgs.nixlore.dev>
References: <230339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230339/commits/e195435fa64a0429595dfcad1e90cafdbb86cb64
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/joerdav/xc/compare/v0.4.0...v0.4.1

Changelog: https://github.com/joerdav/xc/releases/tag/v0.4.1
---
 pkgs/development/tools/xc/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/xc/default.nix b/pkgs/development/tools/xc/default.nix
index 3c5882859e5a..c7612698f46c 100644
--- a/pkgs/development/tools/xc/default.nix
+++ b/pkgs/development/tools/xc/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "xc";
-  version = "0.4.0";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "joerdav";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-pKsttrdXZQnWgJocGtyk7+qze1dpmZTclsUhwun6n8E=";
+    sha256 = "sha256-Dc7MVn9hF2HtXqMvWQ5UsLQW5ZKcFKt7AHcXdiWDs1I=";
   };
 
   vendorHash = "sha256-hCdIO377LiXFKz0GfCmAADTPfoatk8YWzki7lVP3yLw=";
@@ -20,8 +20,9 @@ buildGoModule rec {
   ];
 
   meta = with lib; {
-    homepage = "https://xcfile.dev/";
     description = "Markdown defined task runner";
+    homepage = "https://xcfile.dev/";
+    changelog = "https://github.com/joerdav/xc/releases/tag/${src.rev}";
     license = licenses.mit;
     maintainers = with maintainers; [ figsoda joerdav ];
   };
