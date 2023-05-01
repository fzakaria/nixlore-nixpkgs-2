From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.kornia: add changelog to meta
Date: Mon, 01 May 2023 20:18:44 +0000
Message-ID: <229360.patch.b3d0ead70e5e@nixpkgs.nixlore.dev>
In-Reply-To: <229360@nixpkgs.nixlore.dev>
References: <229360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229360/commits/b3d0ead70e5e4531e668d69b443e43454dd10466
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kornia/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/kornia/default.nix b/pkgs/development/python-modules/kornia/default.nix
index def02a80c456..c36540714acf 100644
--- a/pkgs/development/python-modules/kornia/default.nix
+++ b/pkgs/development/python-modules/kornia/default.nix
@@ -11,6 +11,7 @@ buildPythonPackage rec {
   pname = "kornia";
   version = "0.6.12";
   format = "pyproject";
+
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
@@ -47,6 +48,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     homepage = "https://kornia.github.io/kornia";
+    changelog = "https://github.com/kornia/kornia/releases/tag/v${version}";
     description = "Differentiable computer vision library";
     license = licenses.asl20;
     maintainers = with maintainers; [ bcdarwin ];
