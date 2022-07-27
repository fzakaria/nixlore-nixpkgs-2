From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jackett: 0.20.915 -> 0.20.1466
Date: Wed, 27 Jul 2022 04:12:44 +0000
Message-ID: <183055.patch.e2b0e931c42d@nixpkgs.nixlore.dev>
In-Reply-To: <183055@nixpkgs.nixlore.dev>
References: <183055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183055/commits/e2b0e931c42d9151c78c4140f1156df0f9f1b273
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/jackett/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
index a1ce21bb6bdd..5dd6e5a85d23 100644
--- a/pkgs/servers/jackett/default.nix
+++ b/pkgs/servers/jackett/default.nix
@@ -9,13 +9,13 @@
 
 buildDotnetModule rec {
   pname = "jackett";
-  version = "0.20.915";
+  version = "0.20.1466";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = "v${version}";
-    sha256 = "aKl0PTzmaBPhVihWDP2WMlt3aA9D53w/o/wOFQo7ArA=";
+    sha256 = "UnpVmfxEGOnePkXbyacEn0HIXYkHQO4thQuL10wqHpI=";
   };
 
   projectFile = "src/Jackett.Server/Jackett.Server.csproj";
