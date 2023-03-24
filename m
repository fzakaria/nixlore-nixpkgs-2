From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nextcloud24: 24.0.10 -> 24.0.11
Date: Fri, 24 Mar 2023 18:29:58 +0000
Message-ID: <222930.patch.f9bf71d5f1ee@nixpkgs.nixlore.dev>
In-Reply-To: <222930@nixpkgs.nixlore.dev>
References: <222930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222930/commits/f9bf71d5f1eef470c8c932058f5c879e113090f4
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/nextcloud/server/compare/v24.0.10...v24.0.11
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index b98da0d064eb..fde9b389793e 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -40,8 +40,8 @@ let
   };
 in {
   nextcloud24 = generic {
-    version = "24.0.10";
-    sha256 = "sha256-B6+0gO9wn39BpcR0IsIuMa81DH8TWuDOlTZR9O1qRbk=";
+    version = "24.0.11";
+    sha256 = "sha256-ipsg4rulhRnatEW9VwUJLvOEtX5ZiK7MXK3AU8Q9qIo=";
   };
 
   nextcloud25 = generic {
