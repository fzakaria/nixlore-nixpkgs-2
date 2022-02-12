From: "Pablo Lamela" <palas87@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] epson-201202w: init at 1.0.0
Date: Sat, 12 Feb 2022 00:59:14 +0000
Message-ID: <159387.patch.9e15cfac2352@nixpkgs.nixlore.dev>
In-Reply-To: <159387@nixpkgs.nixlore.dev>
References: <159387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159387/commits/9e15cfac23524b5e0477866a3ba22db35f454bc0
X-GitHub-Login: palas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost verbatim copy of epson-201106w
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 651837453318..9a7e5223d2b3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32816,6 +32816,8 @@ with pkgs;
 
   epson_201207w = callPackage ../misc/drivers/epson_201207w { };
 
+  epson-201202w = callPackage ../misc/drivers/epson-201202w { };
+
   epson-201401w = callPackage ../misc/drivers/epson-201401w { };
 
   epson-201106w = callPackage ../misc/drivers/epson-201106w { };
