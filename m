From: "gounselor" <m.stiller@ymail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] daemontools: fixed trailing whitespace in default.nix
Date: Thu, 23 Mar 2023 22:30:41 +0000
Message-ID: <222801.patch.a63446f976e5@nixpkgs.nixlore.dev>
In-Reply-To: <222801@nixpkgs.nixlore.dev>
References: <222801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222801/commits/a63446f976e51446020823bad281eb5cc4157d25
X-GitHub-Login: gounselor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/daemontools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/daemontools/default.nix b/pkgs/tools/admin/daemontools/default.nix
index d1689fe4829d..07830d6fe687 100644
--- a/pkgs/tools/admin/daemontools/default.nix
+++ b/pkgs/tools/admin/daemontools/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     tar -xz --strip-components=2 -f ${man-pages}
     installManPage daemontools-man/*.8
     install -v -Dm644 daemontools-man/README $man/share/doc/daemontools/README.man
-    # fix svscanboot 
+    # fix svscanboot
     sed -i "s_/command/__"                    "$out/bin/svscanboot"
     sed -i "s_/service_/var/service_g"        "$out/bin/svscanboot"
     sed -i "s_^PATH=.*_PATH=$out/bin:\$PATH_" "$out/bin/svscanboot"
