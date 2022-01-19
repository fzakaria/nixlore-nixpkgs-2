From: "Jason Felice" <jason.m.felice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] podman-compose: available on all unix platforms
Date: Wed, 19 Jan 2022 14:07:30 +0000
Message-ID: <155643.patch.99deb1c41814@nixpkgs.nixlore.dev>
In-Reply-To: <155643@nixpkgs.nixlore.dev>
References: <155643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155643/commits/99deb1c41814a9991756bae8793b074544743898
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/podman-compose/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/podman-compose/default.nix b/pkgs/applications/virtualization/podman-compose/default.nix
index 974aa712d62f..a05ff32e397b 100644
--- a/pkgs/applications/virtualization/podman-compose/default.nix
+++ b/pkgs/applications/virtualization/podman-compose/default.nix
@@ -17,7 +17,7 @@ buildPythonApplication rec {
     description = "An implementation of docker-compose with podman backend";
     homepage = "https://github.com/containers/podman-compose";
     license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     maintainers = [ lib.maintainers.sikmir ] ++ lib.teams.podman.members;
   };
 }
