From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] terraform-providers.cloudstack: remove
Date: Sun, 02 Jan 2022 13:18:49 +0000
Message-ID: <153206.patch.34df29fb4e6a@nixpkgs.nixlore.dev>
In-Reply-To: <153206@nixpkgs.nixlore.dev>
References: <153206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153206/commits/34df29fb4e6a835dc7bcdb00f112a95d42fe2cf1
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform-providers/default.nix     | 1 +
 .../networking/cluster/terraform-providers/providers.json  | 7 -------
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index 16daa7c0b545..16e88977d6a0 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -64,6 +64,7 @@ let
     chef = archived; # added 2022/01
     cherryservers = archived; # added 2022/01
     clc = archived; # added 2022/01
+    cloudstack = throw "removed from nixpkgs"; # added 2022/01
     cobbler = archived; # added 2022/01
     cohesity = archived; # added 2022/01
     dyn = archived; # added 2022/01
diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index 14fdd32cfae4..1c23b8af5509 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -187,13 +187,6 @@
     "sha256": "052pa17a77fkmhvygfgmpz87xlc08qvz1apzc2scg2449xfdv7zb",
     "version": "2.1.2"
   },
-  "cloudstack": {
-    "owner": "terraform-providers",
-    "repo": "terraform-provider-cloudstack",
-    "rev": "v0.3.0",
-    "sha256": "0zmyww6z3j839ydlmv254hr8gcsixng4lcvmiwkhxb3hj1nw8hcw",
-    "version": "0.3.0"
-  },
   "constellix": {
     "owner": "terraform-providers",
     "repo": "terraform-provider-constellix",
