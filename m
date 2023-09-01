From: "Kai Borowiak" <quartoxuna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Update pkgs/development/python-modules/restinstance/default.nix
Date: Fri, 01 Sep 2023 09:00:32 +0000
Message-ID: <252734.patch.5f5fda31c93c@nixpkgs.nixlore.dev>
In-Reply-To: <252734@nixpkgs.nixlore.dev>
References: <252734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252734/commits/5f5fda31c93ca90a4103180bb2cdbc4183516bf8
X-GitHub-Login: quartoxuna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build: add link to changelog

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/development/python-modules/restinstance/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/restinstance/default.nix b/pkgs/development/python-modules/restinstance/default.nix
index 633ae1031efdd..e1ff91678275d 100644
--- a/pkgs/development/python-modules/restinstance/default.nix
+++ b/pkgs/development/python-modules/restinstance/default.nix
@@ -25,6 +25,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Robot Framework library for RESTful JSON APIs";
     homepage = "https://asyrjasalo.github.io/RESTinstance";
+    changelog = "https://github.com/asyrjasalo/RESTinstance/releases/tag/${version}";
     license = licenses.lgpl3Only;
     maintainers = with maintainers; [ asyrjasalo ];
   };
