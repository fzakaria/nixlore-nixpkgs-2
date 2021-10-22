From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] parquet-tools: remove from python-packages.nix
Date: Fri, 22 Oct 2021 11:25:50 +0000
Message-ID: <142562.patch.c63fe7393151@nixpkgs.nixlore.dev>
In-Reply-To: <142562@nixpkgs.nixlore.dev>
References: <142562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142562/commits/c63fe739315129c3ef099a08616c40ca6611d802
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 08d3b561c8f9..14feb421cf36 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5505,8 +5505,6 @@ in {
 
   parquet = callPackage ../development/python-modules/parquet { };
 
-  parquet-tools = callPackage ../development/python-modules/parquet-tools { };
-
   parse = callPackage ../development/python-modules/parse { };
 
   parsedatetime = callPackage ../development/python-modules/parsedatetime { };
