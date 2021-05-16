From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] minio: fix license change
Date: Sun, 16 May 2021 10:00:19 +0000
Message-ID: <123218.patch.02b121bf8543@nixpkgs.nixlore.dev>
In-Reply-To: <123218@nixpkgs.nixlore.dev>
References: <123218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123218/commits/02b121bf85433d7501ee99a44e6a558998091f84
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update from #123130 has moved from Apache 2.0 to AGPLv3
---
 pkgs/servers/minio/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
index ae27fe751deb..47a790bd1976 100644
--- a/pkgs/servers/minio/default.nix
+++ b/pkgs/servers/minio/default.nix
@@ -51,6 +51,6 @@ buildGoModule rec {
     description = "An S3-compatible object storage server";
     maintainers = with maintainers; [ eelco bachp ];
     platforms = platforms.unix;
-    license = licenses.asl20;
+    license = licenses.agpl3Plus;
   };
 }
