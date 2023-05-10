From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] mariadb_108: 10.8.7 -> 10.8.8
Date: Wed, 10 May 2023 16:31:32 +0000
Message-ID: <231109.patch.9701c77b7573@nixpkgs.nixlore.dev>
In-Reply-To: <231109@nixpkgs.nixlore.dev>
References: <231109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231109/commits/9701c77b757385a9175563cecc02ac881d64e8ec
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://mariadb.com/kb/en/mariadb-10-8-8-release-notes/
---
 pkgs/servers/sql/mariadb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 5b97645937a1..26eaadbaee98 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -262,8 +262,8 @@ in
     };
     mariadb_108 = self.callPackage generic {
       # Supported until 2023-05. TODO: remove ahead of 23.05 branchoff
-      version = "10.8.7";
-      hash = "sha256-A6uqsKMvNTjqZZFbrUBBWf2mHEJE9HZJpC6xdUIGuAI=";
+      version = "10.8.8";
+      hash = "sha256-jeGhUYQpdqSS1jMbVD0O2HJZ/ru8A7nrzgfIDXVNY2E=";
       inherit (self.darwin) cctools;
       inherit (self.darwin.apple_sdk.frameworks) CoreServices;
     };
