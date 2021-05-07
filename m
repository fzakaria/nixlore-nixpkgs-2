From: "diegolelis" <diego.o.lelis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add diegolelis as maintainer
Date: Fri, 07 May 2021 10:24:00 +0000
Message-ID: <122013.patch.ee954401c8e5@nixpkgs.nixlore.dev>
In-Reply-To: <122013@nixpkgs.nixlore.dev>
References: <122013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122013/commits/ee954401c8e5e5313c87012ae6edcf0006d94cd0
X-GitHub-Login: DiegoLelis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kops/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
index 97b82006e61a..6358a7565c0d 100644
--- a/pkgs/applications/networking/cluster/kops/default.nix
+++ b/pkgs/applications/networking/cluster/kops/default.nix
@@ -44,7 +44,7 @@ let
           homepage = "https://github.com/kubernetes/kops";
           changelog = "https://github.com/kubernetes/kops/tree/master/docs/releases";
           license = licenses.asl20;
-          maintainers = with maintainers; [ offline zimbatm ];
+          maintainers = with maintainers; [ offline zimbatm diegolelis ];
           platforms = platforms.unix;
         };
       } // attrs';
