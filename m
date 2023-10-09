From: "Andrew Bruce" <me@andrewbruce.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/audio/elektroid/default.nix
Date: Mon, 09 Oct 2023 15:26:24 +0000
Message-ID: <260007.patch.8fc85a21c9ae@nixpkgs.nixlore.dev>
In-Reply-To: <260007@nixpkgs.nixlore.dev>
References: <260007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260007/commits/8fc85a21c9aec2e59634761cab36649646afcab7
X-GitHub-Login: camelpunch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mario Rodas <marsam@users.noreply.github.com>
---
 pkgs/applications/audio/elektroid/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/elektroid/default.nix b/pkgs/applications/audio/elektroid/default.nix
index 5ae80198398f..c76ba7f1c6e5 100644
--- a/pkgs/applications/audio/elektroid/default.nix
+++ b/pkgs/applications/audio/elektroid/default.nix
@@ -19,7 +19,7 @@ in
 stdenv.mkDerivation {
   inherit version;
 
-  name = "elektroid";
+  pname = "elektroid";
 
   src = fetchFromGitHub {
     owner = "dagargo";
