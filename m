From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/shells/fish/plugins/autopair-fish.nix
Date: Wed, 08 Jun 2022 11:53:52 +0000
Message-ID: <176884.patch.823b16599cca@nixpkgs.nixlore.dev>
In-Reply-To: <176884@nixpkgs.nixlore.dev>
References: <176884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176884/commits/823b16599cca144bb0514de926dfdc80c4937ba3
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/autopair-fish.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/shells/fish/plugins/autopair-fish.nix b/pkgs/shells/fish/plugins/autopair-fish.nix
index 57be03019af4..789a44ee97f1 100644
--- a/pkgs/shells/fish/plugins/autopair-fish.nix
+++ b/pkgs/shells/fish/plugins/autopair-fish.nix
@@ -6,7 +6,7 @@ buildFishPlugin rec {
 
   src = fetchFromGitHub {
     owner = "jorgebucaran";
-    repo = "autopair.fish";
+    repo = pname;
     rev = version;
     sha256 = "sha256-l6WJ2kjDO/TnU9FSigjxk5xFp90xl68gDfggkE/wrlM=";
   };
