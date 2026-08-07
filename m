From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] liblapin: fix version date
Date: Fri, 07 Aug 2026 01:27:31 +0000
Message-ID: <550063.patch.298743155805@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/298743155805ab5866ae8169a6e0e29abca822d7
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Damdoshi/LibLapin/commit/27955d24f3efd10fe4f556a4f292d731813d3de3 was made at 2024-05-17
---
 pkgs/by-name/li/liblapin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/liblapin/package.nix b/pkgs/by-name/li/liblapin/package.nix
index b9139cd1e826..e6c183ed6798 100644
--- a/pkgs/by-name/li/liblapin/package.nix
+++ b/pkgs/by-name/li/liblapin/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation {
   pname = "liblapin";
-  version = "0-unstable-2024-05-20";
+  version = "0-unstable-2024-05-17";
 
   src = fetchFromGitHub {
     owner = "Damdoshi";
