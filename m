From: "viq" <vicviq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Reflect Salt rebranding
Date: Tue, 16 Mar 2021 22:10:45 +0000
Message-ID: <116557.patch.51c126d65c5d@nixpkgs.nixlore.dev>
In-Reply-To: <116557@nixpkgs.nixlore.dev>
References: <116557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116557/commits/51c126d65c5d50606e6a8acf722e6061e72874e3
X-GitHub-Login: viq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Salt rebranded itself from https://saltstack.com to https://saltproject.io - reflect the changes in the URLs
---
 pkgs/tools/admin/salt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/salt/default.nix b/pkgs/tools/admin/salt/default.nix
index 592f4cc76486..9a2d8e52fd96 100644
--- a/pkgs/tools/admin/salt/default.nix
+++ b/pkgs/tools/admin/salt/default.nix
@@ -39,8 +39,8 @@ python3.pkgs.buildPythonApplication rec {
   doCheck = false;
 
   meta = with lib; {
-    homepage = "https://saltstack.com/";
-    changelog = "https://docs.saltstack.com/en/latest/topics/releases/${version}.html";
+    homepage = "https://saltproject.io/";
+    changelog = "https://docs.saltproject.io/en/latest/topics/releases/${version}.html";
     description = "Portable, distributed, remote execution and configuration management system";
     maintainers = with maintainers; [ Flakebi ];
     license = licenses.asl20;
