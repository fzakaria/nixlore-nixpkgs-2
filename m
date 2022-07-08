From: "rychale" <alexey.a.rychkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/servers/nosql/influxdb2/default.nix
Date: Fri, 08 Jul 2022 10:53:39 +0000
Message-ID: <180687.patch.bc50e7f75f16@nixpkgs.nixlore.dev>
In-Reply-To: <180687@nixpkgs.nixlore.dev>
References: <180687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180687/commits/bc50e7f75f160d8d8602470dec8feeea343832e6
X-GitHub-Login: rychale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mario Rodas <marsam@users.noreply.github.com>
---
 pkgs/servers/nosql/influxdb2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
index 8c8417fca74a..5d73d9e4c71a 100644
--- a/pkgs/servers/nosql/influxdb2/default.nix
+++ b/pkgs/servers/nosql/influxdb2/default.nix
@@ -1,4 +1,4 @@
-{ buildGo118Module
+{ buildGoModule
 , fetchFromGitHub
 , fetchurl
 , go-bindata
