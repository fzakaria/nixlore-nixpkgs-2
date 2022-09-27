From: "Yaya" <mak@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snowflake: 2.3.0 -> 2.3.1
Date: Tue, 27 Sep 2022 07:59:09 +0000
Message-ID: <193151.patch.6dc5f10d8085@nixpkgs.nixlore.dev>
In-Reply-To: <193151@nixpkgs.nixlore.dev>
References: <193151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193151/commits/6dc5f10d8085caa13c992dcc9e5e2296ea5fcf3b
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitweb.torproject.org/pluggable-transports/snowflake.git/plain/ChangeLog
---
 pkgs/tools/networking/snowflake/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/snowflake/default.nix b/pkgs/tools/networking/snowflake/default.nix
index 5f42f9125486..5118186c4de2 100644
--- a/pkgs/tools/networking/snowflake/default.nix
+++ b/pkgs/tools/networking/snowflake/default.nix
@@ -2,12 +2,12 @@
 
 buildGoModule rec {
   pname = "snowflake";
-  version = "2.3.0";
+  version = "2.3.1";
 
   src = fetchgit {
     url = "https://git.torproject.org/pluggable-transports/${pname}";
     rev = "v${version}";
-    sha256 = "sha256-LQ9QIdj3id6bEzAItMGc3pJFylNP4har79VKUa9qo20=";
+    sha256 = "sha256-4/ZTLyST73krOL87am28TM+1mktchpoCSaASMqQl5e8=";
   };
 
   vendorSha256 = "sha256-a2Ng+D1I0v5odChM6XVVnNwea/0SOTOmdm2dqKaSU3s=";
