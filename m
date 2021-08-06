From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nextcloud20: 20.0.11 -> 20.0.12
Date: Fri, 06 Aug 2021 17:31:18 +0000
Message-ID: <132920.patch.be5d310839d7@nixpkgs.nixlore.dev>
In-Reply-To: <132920@nixpkgs.nixlore.dev>
References: <132920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132920/commits/be5d310839d72c8a3742ff8e1a9fd30d187ca969
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://nextcloud.com/changelog/#20-0-12
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 1776987bae09..199ea0c1ec02 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -44,8 +44,8 @@ in {
   '';
 
   nextcloud20 = generic {
-    version = "20.0.11";
-    sha256 = "sha256-CLrJH5eNTiJJrDzfCg+re3J2qmwxFOe12nUU/QgtD6A=";
+    version = "20.0.12";
+    sha256 = "sha256-gIIPuWVcWv/5nuXMWticcPBKMjJVsCmvs83tj8fdbgY=";
   };
 
   nextcloud21 = generic {
