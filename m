From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.docker: add changelog to meta
Date: Sat, 13 May 2023 19:36:07 +0000
Message-ID: <231725.patch.f36cd7b52e1a@nixpkgs.nixlore.dev>
In-Reply-To: <231725@nixpkgs.nixlore.dev>
References: <231725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231725/commits/f36cd7b52e1a245992b1658eed6aa28e894c8602
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docker/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/docker/default.nix b/pkgs/development/python-modules/docker/default.nix
index 8f8117a6ddea..ce5e6b815df1 100644
--- a/pkgs/development/python-modules/docker/default.nix
+++ b/pkgs/development/python-modules/docker/default.nix
@@ -59,8 +59,9 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    description = "An API client for docker written in Python";
+    description = "An API client for docker";
     homepage = "https://github.com/docker/docker-py";
+    changelog = "https://github.com/docker/docker-py/releases/tag/${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ jonringer ];
   };
