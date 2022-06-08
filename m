From: "Bruno Paulin" <brunopaulin@bpaulin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add bpaulin
Date: Wed, 08 Jun 2022 11:47:32 +0000
Message-ID: <176882.patch.cbdd52e5b7d4@nixpkgs.nixlore.dev>
In-Reply-To: <176882@nixpkgs.nixlore.dev>
References: <176882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176882/commits/cbdd52e5b7d41cc96e711ee9e8cffd1dfb7726a9
X-GitHub-Login: bpaulin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                           | 6 ++++++
 pkgs/applications/networking/cluster/pinniped/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b0e973d82fea..210af3584e23 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15315,4 +15315,10 @@
     githubId = 7775707;
     name = "RB";
   };
+  bpaulin = {
+    email = "brunopaulin@bpaulin.net";
+    github = "bpaulin";
+    githubId = 115711;
+    name = "bpaulin";
+  };
 }
diff --git a/pkgs/applications/networking/cluster/pinniped/default.nix b/pkgs/applications/networking/cluster/pinniped/default.nix
index 0bc206e44c49..9ee8109a94e3 100644
--- a/pkgs/applications/networking/cluster/pinniped/default.nix
+++ b/pkgs/applications/networking/cluster/pinniped/default.nix
@@ -19,6 +19,6 @@ buildGoModule rec{
     description = "Tool to securely log in to your Kubernetes clusters";
     homepage = "https://pinniped.dev/";
     license = licenses.asl20;
-    maintainers = with maintainers; [ "bpaulin" ];
+    maintainers = with maintainers; [ bpaulin ];
   };
 }
