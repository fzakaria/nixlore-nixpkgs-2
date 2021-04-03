From: "WSchnee" <mkt@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/misc/ytfzf/no-update.patch
Date: Sat, 03 Apr 2021 11:09:06 +0000
Message-ID: <118393.patch.6d59b00a6ecf@nixpkgs.nixlore.dev>
In-Reply-To: <118393@nixpkgs.nixlore.dev>
References: <118393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118393/commits/6d59b00a6ecfd4bc19a06cf706eea87825af9f7d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <rschuetz17@gmail.com>
---
 pkgs/tools/misc/ytfzf/no-update.patch | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/ytfzf/no-update.patch b/pkgs/tools/misc/ytfzf/no-update.patch
index 70a6995b0c4d..db7d4b40fccb 100644
--- a/pkgs/tools/misc/ytfzf/no-update.patch
+++ b/pkgs/tools/misc/ytfzf/no-update.patch
@@ -23,8 +23,8 @@ index 42f41c0..f75f5cb 100755
 -
 -	rm "$updatefile"
 -	exit
-+ 	printf "%bUpdates have to be installed through Nix.%b\n" "$c_red" "$c_reset"
-+ 	exit 1
++	printf "%bUpdates have to be installed through Nix.%b\n" "$c_red" "$c_reset"
++	exit 1
  }
  
  scrape_subscriptions () {
