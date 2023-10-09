From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] thanos: add anthonyroussel to maintainers
Date: Mon, 09 Oct 2023 22:18:09 +0000
Message-ID: <260089.patch.f5b47791bcf8@nixpkgs.nixlore.dev>
In-Reply-To: <260089@nixpkgs.nixlore.dev>
References: <260089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260089/commits/f5b47791bcf8d2ee97cca060c3195994cedb2888
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/thanos/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/thanos/default.nix b/pkgs/servers/monitoring/thanos/default.nix
index 46524efa4e36..b6493c7a7dff 100644
--- a/pkgs/servers/monitoring/thanos/default.nix
+++ b/pkgs/servers/monitoring/thanos/default.nix
@@ -50,6 +50,6 @@ buildGoModule rec {
     homepage = "https://github.com/thanos-io/thanos";
     changelog = "https://github.com/thanos-io/thanos/releases/tag/v${version}";
     license = licenses.asl20;
-    maintainers = with maintainers; [ basvandijk ];
+    maintainers = with maintainers; [ basvandijk anthonyroussel ];
   };
 }
