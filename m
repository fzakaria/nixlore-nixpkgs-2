From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/applications/networking/flottbot/default.nix
Date: Tue, 02 May 2023 09:39:57 +0000
Message-ID: <229444.patch.69e23b230192@nixpkgs.nixlore.dev>
In-Reply-To: <229444@nixpkgs.nixlore.dev>
References: <229444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229444/commits/69e23b2301921ef15bb2da6fc1cf7dd90f0215cd
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Janik <80165193+Janik-Haag@users.noreply.github.com>
---
 pkgs/applications/networking/flottbot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/flottbot/default.nix b/pkgs/applications/networking/flottbot/default.nix
index 2d8be5ba0235..dab5776e08ba 100644
--- a/pkgs/applications/networking/flottbot/default.nix
+++ b/pkgs/applications/networking/flottbot/default.nix
@@ -6,7 +6,7 @@ buildGoModule rec {
   src = fetchFromGitHub {
     owner = "target";
     repo = pname;
-    rev = "${pname}-${version}";
+    rev = version;
     sha256 = "ykT719DOgDH+uFyrIF8UNQQwWbf6SkDmEMsjwjjAouQ=";
   };
 
