From: "Arik Grahl" <mail@arik-grahl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] use `hash`/`vendorHash` in favor of `sha256`/`vendorSha256`
Date: Sun, 11 Sep 2022 09:01:07 +0000
Message-ID: <190760.patch.fa3e7042dd0e@nixpkgs.nixlore.dev>
In-Reply-To: <190760@nixpkgs.nixlore.dev>
References: <190760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190760/commits/fa3e7042dd0eddf339d2e52e8d0d1dedd3de9880
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/konf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/konf/default.nix b/pkgs/development/tools/konf/default.nix
index fa8726b6ea98..44e56541db63 100644
--- a/pkgs/development/tools/konf/default.nix
+++ b/pkgs/development/tools/konf/default.nix
@@ -11,10 +11,10 @@ buildGoModule rec {
     rev = "main";
     owner = "SimonTheLeg";
     repo = "konf-go";
-    sha256 = "sha256-UeuR7lsNG2Y0hdpQA5NXBUlSvYeixyKS73N95z5TZ7k=";
+    hash = "sha256-UeuR7lsNG2Y0hdpQA5NXBUlSvYeixyKS73N95z5TZ7k=";
   };
 
-  vendorSha256 = "sha256-sB3j19HrTtaRqNcooqNy8vBvuzxxyGDa7MOtiGoVgN8=";
+  vendorHash = "sha256-sB3j19HrTtaRqNcooqNy8vBvuzxxyGDa7MOtiGoVgN8=";
 
   meta = with lib; {
     description = "Lightweight and blazing fast kubeconfig manager which allows to use different kubeconfigs at the same time";
