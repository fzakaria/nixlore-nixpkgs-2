From: "Ian M. Jones" <ian@ianmjones.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wails: 2.4.1 -> 2.5.1
Date: Sat, 20 May 2023 17:09:12 +0000
Message-ID: <233051.patch.6dbe5d6930d0@nixpkgs.nixlore.dev>
In-Reply-To: <233051@nixpkgs.nixlore.dev>
References: <233051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233051/commits/6dbe5d6930d02ad546ff41dac7fe5c8b50192796
X-GitHub-Login: ianmjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Wails app builder to v2.5.1

Changelogs:
 - https://github.com/wailsapp/wails/releases/tag/v2.5.0
 - https://github.com/wailsapp/wails/releases/tag/v2.5.1
---
 pkgs/development/tools/wails/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/wails/default.nix b/pkgs/development/tools/wails/default.nix
index f7489e69fcda..195eae2e3546 100644
--- a/pkgs/development/tools/wails/default.nix
+++ b/pkgs/development/tools/wails/default.nix
@@ -14,13 +14,13 @@
 
 buildGoModule rec {
   pname = "wails";
-  version = "2.4.1";
+  version = "2.5.1";
 
   src = fetchFromGitHub {
     owner = "wailsapp";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-ei+bp4fwlxZ9ZiXW/FqpqICXpFxpmOKkZZYW0LxHh1s=";
+    sha256 = "sha256-4JTkViqJ1rmVg6JGJ+uZrIo/mh6o1VE39gYoILdFWBE=";
   } + "/v2";
 
   vendorSha256 = "sha256-RiectpUhm24xjgfPZEMDVFSEzPtIjn7L/qC2KE2s5aw=";
