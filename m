From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yaralyzer: relax python-dotenv constraint
Date: Wed, 22 Mar 2023 18:25:08 +0000
Message-ID: <222585.patch.3568a52d85e7@nixpkgs.nixlore.dev>
In-Reply-To: <222585@nixpkgs.nixlore.dev>
References: <222585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222585/commits/3568a52d85e73be5d8cafbc6ed9845ddb063fc36
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/yaralyzer/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/yaralyzer/default.nix b/pkgs/tools/security/yaralyzer/default.nix
index a384280c2f40..4379bbc5c63c 100644
--- a/pkgs/tools/security/yaralyzer/default.nix
+++ b/pkgs/tools/security/yaralyzer/default.nix
@@ -16,6 +16,7 @@ python3.pkgs.buildPythonApplication rec {
   };
 
   pythonRelaxDeps = [
+    "python-dotenv"
     "rich"
   ];
 
