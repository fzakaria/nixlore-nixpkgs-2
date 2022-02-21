From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] datree: fix vendorSha256
Date: Mon, 21 Feb 2022 06:54:15 +0000
Message-ID: <161175.patch.b4287e44fbaa@nixpkgs.nixlore.dev>
In-Reply-To: <161175@nixpkgs.nixlore.dev>
References: <161175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161175/commits/b4287e44fbaa3cf4ec2f31c5fb40b18a5642a5df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/datree/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/datree/default.nix b/pkgs/development/tools/datree/default.nix
index b7cde5f80a97..e94917f15d7c 100644
--- a/pkgs/development/tools/datree/default.nix
+++ b/pkgs/development/tools/datree/default.nix
@@ -11,7 +11,7 @@ buildGoModule rec {
     hash = "sha256-g5u2QQtVmNp01KtUKwC8uoEIuoBDLHsOlRz1Mv0n/y8=";
   };
 
-  vendorSha256 = "sha256-O1ENQCCc0iSAMfZWczoiGMCSx4tu/R/CPsztPx7APuA=";
+  vendorSha256 = "1cvlvlwdk41f145kzifg7rv7ymwhc9k0ck91bn106240rq1igcr0";
 
   ldflags = [
     "-s"
