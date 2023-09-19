From: "Sreekara Chelamalla" <sreec@canva.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bun: 0.6.2 -> 1.0.2
Date: Tue, 19 Sep 2023 06:27:57 +0000
Message-ID: <256034.patch.fa89b8c9126b@nixpkgs.nixlore.dev>
In-Reply-To: <256034@nixpkgs.nixlore.dev>
References: <256034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256034/commits/fa89b8c9126be1408fc8c6a6af9b60ca61eb37a3
X-GitHub-Login: pathway27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/bun/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
index 311c7ffd8d28..b9bd59a89733 100644
--- a/pkgs/development/web/bun/default.nix
+++ b/pkgs/development/web/bun/default.nix
@@ -12,7 +12,7 @@
 }:
 
 stdenvNoCC.mkDerivation rec {
-  version = "0.6.2";
+  version = "1.0.2";
   pname = "bun";
 
   src = passthru.sources.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
