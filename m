From: "dantefromhell" <90508808+dantefromhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anytype: 0.34.3 -> 0.35.1
Date: Tue, 19 Sep 2023 19:14:02 +0000
Message-ID: <256171.patch.d16247280ba7@nixpkgs.nixlore.dev>
In-Reply-To: <256171@nixpkgs.nixlore.dev>
References: <256171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256171/commits/d16247280ba7e6c4d2e59ab529029d8c5f06cd88
X-GitHub-Login: dantefromhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/anytype/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/anytype/default.nix b/pkgs/applications/misc/anytype/default.nix
index c7cfbe53d2de..ef091ad4cccb 100644
--- a/pkgs/applications/misc/anytype/default.nix
+++ b/pkgs/applications/misc/anytype/default.nix
@@ -2,13 +2,13 @@
 
 let
   pname = "anytype";
-  version = "0.34.3";
+  version = "0.35.1";
   name = "Anytype-${version}";
   nameExecutable = pname;
   src = fetchurl {
     url = "https://anytype-release.fra1.cdn.digitaloceanspaces.com/Anytype-${version}.AppImage";
     name = "Anytype-${version}.AppImage";
-    sha256 = "sha256-YJMpCEQ6eJYISGeYgvS6TcQwU2eD6fjgHrHRKA6CQJU=";
+    sha256 = "sha256-8bGdG/yrd3BxVNTVdEk/EPt+QhA0jRhoOv+rXqoouDI=";
   };
   appimageContents = appimageTools.extractType2 { inherit name src; };
 in
