From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/os-specific/linux/cshatag/default.nix
Date: Fri, 27 May 2022 12:31:43 +0000
Message-ID: <174927.patch.9cced935b96d@nixpkgs.nixlore.dev>
In-Reply-To: <174927@nixpkgs.nixlore.dev>
References: <174927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174927/commits/9cced935b96d1551e15253ef6e9dfbe7d911ccb0
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/cshatag/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/cshatag/default.nix b/pkgs/os-specific/linux/cshatag/default.nix
index f60c5838208e..dc210b017a68 100644
--- a/pkgs/os-specific/linux/cshatag/default.nix
+++ b/pkgs/os-specific/linux/cshatag/default.nix
@@ -13,7 +13,7 @@ buildGoModule rec {
 
   vendorSha256 = "sha256-BX7jbYhs3+yeOUvPvz08aV2p14bXNGTag4QYkCHr5DQ=";
 
-  ldflags = [ "-s" "-w"];
+  ldflags = [ "-s" "-w" ];
 
   postInstall = ''
     # Install man page
