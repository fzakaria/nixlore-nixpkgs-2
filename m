From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nmap-parse: 0-unstable-2022-09-26 -> 0.4.0
Date: Sun, 13 Dec 2026 23:18:04 +0000
Message-ID: <602113.patch.cda671442e4a@nixpkgs.nixlore.dev>
In-Reply-To: <602113@nixpkgs.nixlore.dev>
References: <602113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602113/commits/cda671442e4afd8da3d8b29120cdac8c037a2833
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmap-parse/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nm/nmap-parse/package.nix b/pkgs/by-name/nm/nmap-parse/package.nix
index a068a87f2385..217487163b08 100644
--- a/pkgs/by-name/nm/nmap-parse/package.nix
+++ b/pkgs/by-name/nm/nmap-parse/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "nmap-parse";
-  version = "0-unstable-2022-09-26";
+  version = "0.4.0";
   pyproject = false;
 
   src = fetchFromGitHub {
