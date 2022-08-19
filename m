From: "Stefan Majewsky" <majewsky@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portunus: 1.1.0-beta.2 -> 1.1.0
Date: Fri, 19 Aug 2022 14:41:40 +0000
Message-ID: <187460.patch.a62e8655016d@nixpkgs.nixlore.dev>
In-Reply-To: <187460@nixpkgs.nixlore.dev>
References: <187460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187460/commits/a62e8655016da2f4c2d4143a0ce7ec6d5e241ffd
X-GitHub-Login: majewsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: <https://github.com/majewsky/portunus/releases/tag/v1.1.0>
---
 pkgs/servers/portunus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/portunus/default.nix b/pkgs/servers/portunus/default.nix
index c0ee915c7bbe..a59df99c8d18 100644
--- a/pkgs/servers/portunus/default.nix
+++ b/pkgs/servers/portunus/default.nix
@@ -5,13 +5,13 @@
 
 buildGoModule rec {
   pname = "portunus";
-  version = "1.1.0-beta.2";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "majewsky";
     repo = "portunus";
     rev = "v${version}";
-    sha256 = "sha256-hGOMbaEWecgQvpk/2E8mcJZ9QMjllIhS3RBr7PKnbjQ=";
+    sha256 = "sha256-+sq5Wja0tVkPZ0Z++K2A6my9LfLJ4twxtoEAS6LHqzE=";
   };
 
   vendorSha256 = null;
