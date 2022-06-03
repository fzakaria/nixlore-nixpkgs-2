From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] k0sctl: remove unused fetchpatch from args
Date: Fri, 03 Jun 2022 09:48:08 +0000
Message-ID: <176085.patch.440555e952e6@nixpkgs.nixlore.dev>
In-Reply-To: <176085@nixpkgs.nixlore.dev>
References: <176085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176085/commits/440555e952e67d463601b1ce10f2d922bc5ea146
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/k0sctl/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/k0sctl/default.nix b/pkgs/applications/networking/cluster/k0sctl/default.nix
index 0a4ff22083fd..2d6f7ea2ac96 100644
--- a/pkgs/applications/networking/cluster/k0sctl/default.nix
+++ b/pkgs/applications/networking/cluster/k0sctl/default.nix
@@ -1,7 +1,6 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
-, fetchpatch
 , installShellFiles
 }:
 
