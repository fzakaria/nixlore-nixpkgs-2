From: "Julien DOCHE" <julien.doche@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flawfinder: Add supported platforms
Date: Thu, 10 Jun 2021 10:05:39 +0000
Message-ID: <126464.patch.edbd277ddc86@nixpkgs.nixlore.dev>
In-Reply-To: <126464@nixpkgs.nixlore.dev>
References: <126464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126464/commits/edbd277ddc86df69e935e9868e69913d45001609
X-GitHub-Login: St0rmingBr4in
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package cannot be installed otherwise.

Signed-off-by: Julien DOCHE <julien.doche@gmail.com>
---
 pkgs/development/tools/flawfinder/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/flawfinder/default.nix b/pkgs/development/tools/flawfinder/default.nix
index 28805b4abe43..554ca92b8c0e 100644
--- a/pkgs/development/tools/flawfinder/default.nix
+++ b/pkgs/development/tools/flawfinder/default.nix
@@ -31,5 +31,6 @@ stdenv.mkDerivation rec {
     homepage = "https://dwheeler.com/flawfinder/";
     license = with licenses; [ gpl2Only ];
     maintainers = with maintainers; [ fab ];
+    platforms = platforms.all;
   };
 }
