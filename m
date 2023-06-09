From: "rayanpiro" <46218596+rayanpiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Update pkgs/development/python-modules/dagger-io/default.nix
Date: Fri, 09 Jun 2023 20:12:51 +0000
Message-ID: <236916.patch.ddabade1ae25@nixpkgs.nixlore.dev>
In-Reply-To: <236916@nixpkgs.nixlore.dev>
References: <236916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236916/commits/ddabade1ae25a47d7e56331bac339f4a9683eb72
X-GitHub-Login: rayanpiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/python-modules/dagger-io/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dagger-io/default.nix b/pkgs/development/python-modules/dagger-io/default.nix
index 63d0da3a429e..d6f2785a06bf 100644
--- a/pkgs/development/python-modules/dagger-io/default.nix
+++ b/pkgs/development/python-modules/dagger-io/default.nix
@@ -51,7 +51,7 @@ buildPythonPackage rec {
     typing-extensions
   ];
   meta = with lib; {
-    description = "Dagger is a programmable CI/CD engine that runs your pipelines in containers.";
+    description = "Dagger is a programmable CI/CD engine that runs your pipelines in containers";
     homepage = "https://github.com/dagger/dagger";
     changelog = "https://github.com/dagger/dagger/releases/tag/v${version}";
     license = licenses.asl20 ;
