From: "Jakob Hagl" <jakob.hagl@hellothere.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] Fix trailing whitespace
Date: Wed, 13 Oct 2021 10:01:36 +0000
Message-ID: <141480.patch.1fad84f0cd68@nixpkgs.nixlore.dev>
In-Reply-To: <141480@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480/commits/1fad84f0cd687a235c1e79af1c4b0eb567882a6e
X-GitHub-Login: Jakobu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dbbb9e5b5cca..bf01e312ee54 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7903,7 +7903,7 @@ with pkgs;
     # https://github.com/theotherp/nzbhydra2/#how-to-run
     jre = openjdk11;
   };
-  
+
   nzyme = callPackage ../servers/web-apps/nzyme { };
 
   oapi-codegen = callPackage ../tools/networking/oapi-codegen { };
