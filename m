From: "Stephane TEYSSIER" <stephane.teyssier@wescale.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] terraform-providers: remove useless argument
Date: Tue, 13 Apr 2021 10:12:55 +0000
Message-ID: <119314.patch.ae4b052cb5ff@nixpkgs.nixlore.dev>
In-Reply-To: <119314@nixpkgs.nixlore.dev>
References: <119314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119314/commits/ae4b052cb5ffcb5935f17c2f19fb5261a12c3baf
X-GitHub-Login: yesteph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/terraform-providers/default.nix           | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
index 5df8f51eafda..d88602d75bae 100644
--- a/pkgs/applications/networking/cluster/terraform-providers/default.nix
+++ b/pkgs/applications/networking/cluster/terraform-providers/default.nix
@@ -3,7 +3,6 @@
 , buildGoPackage
 , fetchFromGitHub
 , callPackage
-, runtimeShell
 }:
 let
   list = lib.importJSON ./providers.json;
