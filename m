From: "Mostly Void" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/misc/brev-cli/default.nix
Date: Sun, 21 Aug 2022 13:33:54 +0000
Message-ID: <187744.patch.ff3ff2d667b5@nixpkgs.nixlore.dev>
In-Reply-To: <187744@nixpkgs.nixlore.dev>
References: <187744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187744/commits/ff3ff2d667b5f320379cf357f34e4a13fcbbaa2a
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/misc/brev-cli/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/misc/brev-cli/default.nix b/pkgs/development/misc/brev-cli/default.nix
index eeceaba198f7..762caa27a011 100644
--- a/pkgs/development/misc/brev-cli/default.nix
+++ b/pkgs/development/misc/brev-cli/default.nix
@@ -20,6 +20,8 @@ buildGoModule rec {
   subPackages = [ "." ];
 
   ldflags = [
+    "-s"
+    "-w"
     "-X github.com/brevdev/brev-cli/pkg/cmd/version.Version=${src.rev}"
   ];
 
