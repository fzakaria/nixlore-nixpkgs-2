From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] prospector: add changelog to meta
Date: Tue, 20 Dec 2022 15:57:30 +0000
Message-ID: <207020.patch.3c6ee2f1ba8a@nixpkgs.nixlore.dev>
In-Reply-To: <207020@nixpkgs.nixlore.dev>
References: <207020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207020/commits/3c6ee2f1ba8a0416c9c5ef8fd885a7c639cf7292
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/prospector/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/prospector/default.nix b/pkgs/development/tools/prospector/default.nix
index 5594e7e083e9..95b5512c6fca 100644
--- a/pkgs/development/tools/prospector/default.nix
+++ b/pkgs/development/tools/prospector/default.nix
@@ -72,6 +72,7 @@ python3.pkgs.buildPythonApplication rec {
   meta = with lib; {
     description = "Tool to analyse Python code and output information about errors, potential problems, convention violations and complexity";
     homepage = "https://github.com/PyCQA/prospector";
+    changelog = "https://github.com/PyCQA/prospector/blob/v${version}/CHANGELOG.rst";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ kamadorueda ];
   };
