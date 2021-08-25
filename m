From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/kubernetes-controller-tools/default.nix
Date: Wed, 25 Aug 2021 01:24:25 +0000
Message-ID: <135614.patch.dadefa18fe81@nixpkgs.nixlore.dev>
In-Reply-To: <135614@nixpkgs.nixlore.dev>
References: <135614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135614/commits/dadefa18fe813d77123e9dbdbdfec515ef112c9d
X-GitHub-Login: michojel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/kubernetes-controller-tools/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/kubernetes-controller-tools/default.nix b/pkgs/development/tools/kubernetes-controller-tools/default.nix
index 534f606dc45d..e1aacd306738 100644
--- a/pkgs/development/tools/kubernetes-controller-tools/default.nix
+++ b/pkgs/development/tools/kubernetes-controller-tools/default.nix
@@ -26,6 +26,5 @@ buildGoModule rec {
     homepage = "https://github.com/kubernetes-sigs/controller-tools";
     license = licenses.asl20;
     maintainers = with maintainers; [ michojel ];
-    platforms = platforms.linux ++ platforms.darwin;
   };
 }
