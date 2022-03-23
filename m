From: "Eric Bailey" <e.bailey@sportradar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kops: add me as maintainer
Date: Wed, 23 Mar 2022 00:36:56 +0000
Message-ID: <165343.patch.8e51cb22e9ba@nixpkgs.nixlore.dev>
In-Reply-To: <165343@nixpkgs.nixlore.dev>
References: <165343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165343/commits/8e51cb22e9baae0da425f71e30752b81f91c666e
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kops/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
index 54f66fa17a8a..da8e14d1f307 100644
--- a/pkgs/applications/networking/cluster/kops/default.nix
+++ b/pkgs/applications/networking/cluster/kops/default.nix
@@ -43,7 +43,7 @@ let
           homepage = "https://github.com/kubernetes/kops";
           changelog = "https://github.com/kubernetes/kops/tree/master/docs/releases";
           license = licenses.asl20;
-          maintainers = with maintainers; [ offline zimbatm diegolelis ];
+          maintainers = with maintainers; [ offline zimbatm diegolelis yurrriq ];
           platforms = platforms.unix;
         };
       } // attrs';
