From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.invoke: 1.7.3 -> 2.0.0
Date: Fri, 03 Mar 2023 13:50:21 +0000
Message-ID: <219359.patch.dcfcb828975f@nixpkgs.nixlore.dev>
In-Reply-To: <219359@nixpkgs.nixlore.dev>
References: <219359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219359/commits/dcfcb828975f1a6dc5e9071580fc7a056a034933
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/pyinvoke/invoke/releases/tag/2.0.0
Diff: https://github.com/pyinvoke/invoke/compare/1.7.3...2.0.0
---
 pkgs/development/python-modules/invoke/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/invoke/default.nix b/pkgs/development/python-modules/invoke/default.nix
index 3b154063404f..d46e8ee38e5e 100644
--- a/pkgs/development/python-modules/invoke/default.nix
+++ b/pkgs/development/python-modules/invoke/default.nix
@@ -28,6 +28,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Pythonic task execution";
+    changelog = "https://github.com/pyinvoke/invoke/releases/tag/${version}";
+    downloadPage = "https://github.com/pyinvoke/invoke";
     homepage = "https://www.pyinvoke.org/";
     license = licenses.bsd2;
     maintainers = with maintainers; [ ];
