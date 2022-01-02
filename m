From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] terraform-providers.segment: remove
Date: Sun, 02 Jan 2022 13:18:50 +0000
Message-ID: <153206.patch.b9d21473c354@nixpkgs.nixlore.dev>
In-Reply-To: <153206@nixpkgs.nixlore.dev>
References: <153206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153206/commits/b9d21473c354923ec5e0e1eab6e591c50e876334
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform-providers/default.nix     | 1 +
 .../networking/cluster/terraform-providers/providers.json  | 7 -------
 2 files changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index 16e88977d6a0..96fb26079964 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -87,6 +87,7 @@ let
     rancher = archived; # added 2022/01
     rightscale = archived; # added 2022/01
     runscope = archived; # added 2022/01
+    segment = throw "removed from nixpkgs"; # added 2022/01
     softlayer = archived; # added 2022/01
     telefonicaopencloud = archived; # added 2022/01
     terraform = archived; # added 2022/01
diff --git a/pkgs/applications/networking/cluster/terraform-providers/providers.json b/pkgs/applications/networking/cluster/terraform-providers/providers.json
index 1c23b8af5509..a473bfa00740 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/providers.json
+++ b/pkgs/applications/networking/cluster/terraform-providers/providers.json
@@ -815,13 +815,6 @@
     "vendorSha256": null,
     "version": "1.2.0"
   },
-  "segment": {
-    "owner": "ajbosco",
-    "repo": "terraform-provider-segment",
-    "rev": "v0.2.0",
-    "sha256": "0ic5b9djhnb1bs2bz3zdprgy3r55dng09xgc4d9l9fyp85g2amaz",
-    "version": "0.2.0"
-  },
   "selectel": {
     "owner": "terraform-providers",
     "repo": "terraform-provider-selectel",
