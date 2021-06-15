From: "Benjamin Smith" <bsmith@extole.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update terraform_0_11 to 0.11.15
Date: Tue, 15 Jun 2021 04:48:30 +0000
Message-ID: <126909.patch.a4bfb6abcac6@nixpkgs.nixlore.dev>
In-Reply-To: <126909@nixpkgs.nixlore.dev>
References: <126909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126909/commits/a4bfb6abcac6fd7e8c17d68de1c3f9045360e260
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/terraform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
index b531055a1bfc..e8e6ea8e7368 100644
--- a/pkgs/applications/networking/cluster/terraform/default.nix
+++ b/pkgs/applications/networking/cluster/terraform/default.nix
@@ -110,8 +110,8 @@ let
   ];
 in rec {
   terraform_0_11 = pluggable (generic {
-    version = "0.11.14";
-    sha256 = "1bzz5wy13gh8j47mxxp6ij6yh20xmxd9n5lidaln3mf1bil19dmc";
+    version = "0.11.15";
+    sha256 = "15qs7zwz18cmp8xnkf9rwqmracy7va1n480apxiaijrgvai8sv8n";
     patches = [ ./provider-path.patch ];
     passthru = { inherit plugins; };
   });
