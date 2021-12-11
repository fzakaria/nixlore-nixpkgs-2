From: "Zhaofeng Li" <hello@zhaofeng.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] unifi6: 6.5.53 -> 6.5.54
Date: Sat, 11 Dec 2021 23:14:34 +0000
Message-ID: <150329.patch.48feb21a3c21@nixpkgs.nixlore.dev>
In-Reply-To: <150329@nixpkgs.nixlore.dev>
References: <150329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150329/commits/48feb21a3c2118c7eea3c28169c9a7349b556e74
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/unifi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/unifi/default.nix b/pkgs/servers/unifi/default.nix
index d73fd19cd84a..3d3ac89e6c0d 100644
--- a/pkgs/servers/unifi/default.nix
+++ b/pkgs/servers/unifi/default.nix
@@ -52,7 +52,7 @@ in rec {
   };
 
   unifi6 = generic {
-    version = "6.5.53";
-    sha256 = "0fk7xk3nhci0abvl1vfbjx3ajgw8qwb7f2rgzz8s8h5flhjjaysb";
+    version = "6.5.54";
+    sha256 = "sha256-M2gYqKZi0czFgfWx0tTW43b+aUVqS6Mg+misRB9/Fes=";
   };
 }
