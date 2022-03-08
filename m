From: "QuantMint" <quantmint@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bottles: 2022.2.28-trento-1 -> 2022.2.28-trento-4
Date: Tue, 08 Mar 2022 14:33:45 +0000
Message-ID: <163333.patch.363489a26bf0@nixpkgs.nixlore.dev>
In-Reply-To: <163333@nixpkgs.nixlore.dev>
References: <163333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163333/commits/363489a26bf0d504ff3eacb2772b4b8058a4be19
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bottles/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/bottles/default.nix b/pkgs/applications/misc/bottles/default.nix
index 865e3a849a1d..a9c15a6e62c4 100644
--- a/pkgs/applications/misc/bottles/default.nix
+++ b/pkgs/applications/misc/bottles/default.nix
@@ -20,8 +20,8 @@ let
 in
 python3Packages.buildPythonApplication rec {
   pname = "bottles";
-  version = "2022.2.28-trento-1";
-  sha256 = "tE6YuuZZcs3RKxs1S6OoGt0CXz3oHUi/sopFN0iywds=";
+  version = "2022.2.28-trento-4";
+  sha256 = "0aar2nr8id7mrpj4b64avya3nh8h6x4wzxbzwxg0ya3smq1i3niz";
 
   src = fetchFromGitHub {
     owner = "bottlesdevs";
