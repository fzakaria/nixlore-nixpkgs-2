From: "Luigi311" <git@luigi311.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix trailing whitespace
Date: Mon, 05 Dec 2022 10:31:00 +0000
Message-ID: <204624.patch.8af0e8a3145e@nixpkgs.nixlore.dev>
In-Reply-To: <204624@nixpkgs.nixlore.dev>
References: <204624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204624/commits/8af0e8a3145edc3f58383e860825b53c10cecb3f
X-GitHub-Login: luigi311
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/clickable/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/clickable/default.nix b/pkgs/development/tools/clickable/default.nix
index c929d53681dc..b3aa0be9e18c 100644
--- a/pkgs/development/tools/clickable/default.nix
+++ b/pkgs/development/tools/clickable/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     argcomplete
     watchdog
   ];
-  
+
   # Disable checks due to them requiring docker or networking
   doCheck = false;
 
