From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Update pkgs/applications/networking/cluster/kubecfg/default.nix
Date: Thu, 21 Oct 2021 06:50:31 +0000
Message-ID: <142449.patch.232362785702@nixpkgs.nixlore.dev>
In-Reply-To: <142449@nixpkgs.nixlore.dev>
References: <142449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142449/commits/23236278570266dee9d94c317e28500541a11257
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/kubecfg/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/kubecfg/default.nix b/pkgs/applications/networking/cluster/kubecfg/default.nix
index 7850dacec1b6..316aa14d29f6 100644
--- a/pkgs/applications/networking/cluster/kubecfg/default.nix
+++ b/pkgs/applications/networking/cluster/kubecfg/default.nix
@@ -1,6 +1,6 @@
 { lib, buildGoPackage, fetchFromGitHub, installShellFiles }:
 
-buildGoPackage {
+buildGoPackage rec {
   pname = "kubecfg";
   inherit version;
 
