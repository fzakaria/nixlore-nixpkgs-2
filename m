From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kubernetes: remove maintainer
Date: Mon, 07 Aug 2023 02:35:51 +0000
Message-ID: <247632.patch.12a18b8fc300@nixpkgs.nixlore.dev>
In-Reply-To: <247632@nixpkgs.nixlore.dev>
References: <247632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247632/commits/12a18b8fc30028868974f9ef84c31c1c5c4e143f
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CODEOWNERS        | 6 ------
 maintainers/team-list.nix | 1 -
 2 files changed, 7 deletions(-)

diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
index 98a7022088eb..71f1916230fa 100644
--- a/.github/CODEOWNERS
+++ b/.github/CODEOWNERS
@@ -275,12 +275,6 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 # terraform providers
 /pkgs/applications/networking/cluster/terraform-providers @zowoq
 
-# kubernetes
-/nixos/doc/manual/configuration/kubernetes.chapter.md @zowoq
-/nixos/modules/services/cluster/kubernetes            @zowoq
-/nixos/tests/kubernetes                               @zowoq
-/pkgs/applications/networking/cluster/kubernetes      @zowoq
-
 # Matrix
 /pkgs/servers/heisenbridge                                 @piegamesde
 /pkgs/servers/matrix-conduit                               @piegamesde
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index f541d01a684b..888fee3f0048 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -425,7 +425,6 @@ with lib.maintainers; {
       offline
       saschagrunert
       srhb
-      zowoq
     ];
     scope = "Maintain the Kubernetes package and module";
     shortName = "Kubernetes";
