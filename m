From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fishPlugins.autopair-fish: 1.0.3 -> 1.0.4
Date: Wed, 08 Jun 2022 11:53:53 +0000
Message-ID: <176884.patch.a3ced279adfd@nixpkgs.nixlore.dev>
In-Reply-To: <176884@nixpkgs.nixlore.dev>
References: <176884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176884/commits/a3ced279adfdce96b739e6ca4aefca554c5f0ee3
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/autopair-fish.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/shells/fish/plugins/autopair-fish.nix b/pkgs/shells/fish/plugins/autopair-fish.nix
index 789a44ee97f1..292d492f2046 100644
--- a/pkgs/shells/fish/plugins/autopair-fish.nix
+++ b/pkgs/shells/fish/plugins/autopair-fish.nix
@@ -2,13 +2,13 @@
 
 buildFishPlugin rec {
   pname = "autopair.fish";
-  version = "1.0.3";
+  version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "jorgebucaran";
     repo = pname;
     rev = version;
-    sha256 = "sha256-l6WJ2kjDO/TnU9FSigjxk5xFp90xl68gDfggkE/wrlM=";
+    sha256 = "sha256-s1o188TlwpUQEN3X5MxUlD/2CFCpEkWu83U9O+wg3VU=";
   };
 
   meta = with lib; {
