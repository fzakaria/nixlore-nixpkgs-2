From: "Bryan A. S" <53131727+bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] img: Add myself as a maintainer
Date: Tue, 09 Nov 2021 23:08:11 +0000
Message-ID: <145272.patch.1e061fc8892d@nixpkgs.nixlore.dev>
In-Reply-To: <145272@nixpkgs.nixlore.dev>
References: <145272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145272/commits/1e061fc8892de1a9ea05f1bfc51ad0c24d5623e8
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/img/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/img/default.nix b/pkgs/development/tools/img/default.nix
index 5b0a40adf232..17daf49ff230 100644
--- a/pkgs/development/tools/img/default.nix
+++ b/pkgs/development/tools/img/default.nix
@@ -50,6 +50,6 @@ buildGoModule rec {
     description = "Standalone, daemon-less, unprivileged Dockerfile and OCI compatible container image builder. ";
     license = licenses.mit;
     homepage = "https://github.com/genuinetools/img";
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ bryanasdev000 ];
   };
 }
