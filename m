From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/networking/cluster/terraform-providers/teleport/default.nix
Date: Wed, 22 Sep 2021 17:01:08 +0000
Message-ID: <138972.patch.9d128da59b2d@nixpkgs.nixlore.dev>
In-Reply-To: <138972@nixpkgs.nixlore.dev>
References: <138972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138972/commits/9d128da59b2d83f0f7f3b379e058c3b4401aa23a
X-GitHub-Login: justinas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform-providers/teleport/default.nix  | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/teleport/default.nix b/pkgs/applications/networking/cluster/terraform-providers/teleport/default.nix
index b131500fa727..733d15408746 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/teleport/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/teleport/default.nix
@@ -1,4 +1,5 @@
 { lib, fetchFromGitHub, buildGoModule }:
+
 buildGoModule rec {
   pname = "terraform-provider-teleport";
   version = "7.3.0";
