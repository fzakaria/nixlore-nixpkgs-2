From: "Arik Grahl" <mail@arik-grahl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] specify version in `rev`
Date: Sun, 11 Sep 2022 09:01:09 +0000
Message-ID: <190760.patch.d2e328699628@nixpkgs.nixlore.dev>
In-Reply-To: <190760@nixpkgs.nixlore.dev>
References: <190760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190760/commits/d2e32869962884d5f18f08b372bb1737c55906ba
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/konf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/konf/default.nix b/pkgs/development/tools/konf/default.nix
index dbae81fdf677..61711a6ebae2 100644
--- a/pkgs/development/tools/konf/default.nix
+++ b/pkgs/development/tools/konf/default.nix
@@ -8,7 +8,7 @@ buildGoModule rec {
   version = "0.2.0";
 
   src = fetchFromGitHub {
-    rev = "main";
+    rev = "v${version}";
     owner = "SimonTheLeg";
     repo = "konf-go";
     hash = "sha256-UeuR7lsNG2Y0hdpQA5NXBUlSvYeixyKS73N95z5TZ7k=";
