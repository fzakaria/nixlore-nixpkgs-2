From: "endorama" <endorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] go-task: fix some whitespaces
Date: Wed, 24 Mar 2021 10:49:38 +0000
Message-ID: <117455.patch.54996dfdc9c4@nixpkgs.nixlore.dev>
In-Reply-To: <117455@nixpkgs.nixlore.dev>
References: <117455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117455/commits/54996dfdc9c454931bb625e846e553642c0247f7
X-GitHub-Login: endorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/go-task/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/go-task/default.nix b/pkgs/development/tools/go-task/default.nix
index bf29df8292de..d2ea8a4f6bd5 100644
--- a/pkgs/development/tools/go-task/default.nix
+++ b/pkgs/development/tools/go-task/default.nix
@@ -20,10 +20,10 @@ buildGoModule rec {
   buildFlagsArray = [
     "-ldflags=-s -w -X main.version=${version}"
   ];
-  
+
   postInstall = ''
     ln -s $out/bin/task $out/bin/go-task
-  '';  
+  '';
 
   meta = with lib; {
     homepage = "https://taskfile.dev/";
