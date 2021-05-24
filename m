From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/cluster/kubeone/default.nix
Date: Mon, 24 May 2021 08:53:45 +0000
Message-ID: <124238.patch.b58a958ffb96@nixpkgs.nixlore.dev>
In-Reply-To: <124238@nixpkgs.nixlore.dev>
References: <124238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124238/commits/b58a958ffb9655e3d954f41840dfc6202d5cc99f
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kubeone/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kubeone/default.nix b/pkgs/applications/networking/cluster/kubeone/default.nix
index 383c5a45e562..4876233cd29f 100644
--- a/pkgs/applications/networking/cluster/kubeone/default.nix
+++ b/pkgs/applications/networking/cluster/kubeone/default.nix
@@ -32,6 +32,5 @@ buildGoModule rec {
     homepage = "https://kubeone.io/";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ lblasc ];
-    platforms = lib.platforms.unix;
   };
 }
