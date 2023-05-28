From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud26: 26.0.1 -> 26.0.2
Date: Sun, 28 May 2023 21:43:15 +0000
Message-ID: <234697.patch.72a91b65a0d2@nixpkgs.nixlore.dev>
In-Reply-To: <234697@nixpkgs.nixlore.dev>
References: <234697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234697/commits/72a91b65a0d2f1d6a4e67005266d5265f239aa38
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nextcloud.com/changelog/#26-0-2
(cherry picked from commit 2ede3cb62147cc3a6b46d143187610a8eab59dcb)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 7c22008e8dbc..44b1083400f5 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -57,8 +57,8 @@ in {
   };
 
   nextcloud26 = generic {
-    version = "26.0.1";
-    sha256 = "sha256-b5xqEkjXyK9K1HPXOkJWX2rautRTHFz6V7w0l7K2T0g=";
+    version = "26.0.2";
+    sha256 = "sha256-89sOxeCq/3wIjrNPdS1315kTvGeE4PxHqEzaoo5WejM=";
   };
 
   # tip: get the sha with:
