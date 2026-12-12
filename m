From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbutools: 0-unstable-2023-06-06 -> 1.1
Date: Sat, 12 Dec 2026 21:52:25 +0000
Message-ID: <601545.patch.8a62fbd9b611@nixpkgs.nixlore.dev>
In-Reply-To: <601545@nixpkgs.nixlore.dev>
References: <601545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601545/commits/8a62fbd9b6116497cbaa253729e76d5c7f14b35f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbutools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nb/nbutools/package.nix b/pkgs/by-name/nb/nbutools/package.nix
index e34468024fca..22860e0392a0 100644
--- a/pkgs/by-name/nb/nbutools/package.nix
+++ b/pkgs/by-name/nb/nbutools/package.nix
@@ -6,7 +6,7 @@
 
 python3.pkgs.buildPythonApplication {
   pname = "nbutools";
-  version = "0-unstable-2023-06-06";
+  version = "1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
