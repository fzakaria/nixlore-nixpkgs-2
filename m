From: "Arik Grahl" <mail@arik-grahl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] change order in `fetchFromGitHub`
Date: Sun, 11 Sep 2022 09:01:10 +0000
Message-ID: <190760.patch.58fe78b99b16@nixpkgs.nixlore.dev>
In-Reply-To: <190760@nixpkgs.nixlore.dev>
References: <190760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190760/commits/58fe78b99b167a51acd6ba87ba7c7e47da9cbb85
X-GitHub-Login: arikgrahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/konf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/konf/default.nix b/pkgs/development/tools/konf/default.nix
index 61711a6ebae2..9747dbe69616 100644
--- a/pkgs/development/tools/konf/default.nix
+++ b/pkgs/development/tools/konf/default.nix
@@ -8,9 +8,9 @@ buildGoModule rec {
   version = "0.2.0";
 
   src = fetchFromGitHub {
-    rev = "v${version}";
     owner = "SimonTheLeg";
     repo = "konf-go";
+    rev = "v${version}";
     hash = "sha256-UeuR7lsNG2Y0hdpQA5NXBUlSvYeixyKS73N95z5TZ7k=";
   };
 
