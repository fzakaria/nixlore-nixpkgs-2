From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] istioctl: maintainers: replace `veehaitch` with `superherointj`
Date: Wed, 06 Apr 2022 19:54:08 +0000
Message-ID: <167575.patch.42d4c6361f72@nixpkgs.nixlore.dev>
In-Reply-To: <167575@nixpkgs.nixlore.dev>
References: <167575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167575/commits/42d4c6361f728d1ca84fae920abc09d1bd158a7c
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/istioctl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/istioctl/default.nix b/pkgs/applications/networking/cluster/istioctl/default.nix
index 84ba5330da10..ce6c622c95ed 100644
--- a/pkgs/applications/networking/cluster/istioctl/default.nix
+++ b/pkgs/applications/networking/cluster/istioctl/default.nix
@@ -37,7 +37,7 @@ buildGoModule rec {
     description = "Istio configuration command line utility for service operators to debug and diagnose their Istio mesh";
     homepage = "https://istio.io/latest/docs/reference/commands/istioctl";
     license = licenses.asl20;
-    maintainers = with maintainers; [ veehaitch ];
+    maintainers = with maintainers; [ superherointj ];
     platforms = platforms.unix;
   };
 }
