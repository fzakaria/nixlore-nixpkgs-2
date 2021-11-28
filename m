From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] concatScript: formatting
Date: Sun, 28 Nov 2021 10:51:12 +0000
Message-ID: <147690.patch.767d56e8347c@nixpkgs.nixlore.dev>
In-Reply-To: <147690@nixpkgs.nixlore.dev>
References: <147690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147690/commits/767d56e8347c2ff2fb95a8dc4f5532ca148afba3
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Hensing <roberth@users.noreply.github.com>
---
 pkgs/build-support/trivial-builders.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/trivial-builders.nix b/pkgs/build-support/trivial-builders.nix
index b02afb37943a..a7120e334333 100644
--- a/pkgs/build-support/trivial-builders.nix
+++ b/pkgs/build-support/trivial-builders.nix
@@ -380,7 +380,7 @@ rec {
    * concatScript "my-file" [ file1 file2 ]
    *
   */
-  concatScript = name: files: concatTextFile { inherit name files; executable=true; };
+  concatScript = name: files: concatTextFile { inherit name files; executable = true; };
 
 
   /*
