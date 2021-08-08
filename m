From: "j-hui" <j-hui@cs.columbia.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vieb: Use 7za instead of 7z
Date: Sun, 08 Aug 2021 14:32:52 +0000
Message-ID: <133151.patch.6ed50f7dbf1e@nixpkgs.nixlore.dev>
In-Reply-To: <133151@nixpkgs.nixlore.dev>
References: <133151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133151/commits/6ed50f7dbf1e7fcd9ec74285de4b1cbdd5398c2f
X-GitHub-Login: j-hui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/vieb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/vieb/default.nix b/pkgs/applications/networking/browsers/vieb/default.nix
index 25d82d0b7e27..8853ec46d1e8 100644
--- a/pkgs/applications/networking/browsers/vieb/default.nix
+++ b/pkgs/applications/networking/browsers/vieb/default.nix
@@ -37,7 +37,7 @@ mkYarnPackage rec {
     unlink $out/libexec/vieb/deps/vieb/node_modules
     ln -s $out/libexec/vieb/node_modules $out/libexec/vieb/deps/vieb/node_modules
 
-    find $out/libexec/vieb/node_modules/7zip-bin -name 7za -exec ln -s -f ${p7zip}/bin/7z {} ';'
+    find $out/libexec/vieb/node_modules/7zip-bin -name 7za -exec ln -s -f ${p7zip}/bin/7za {} ';'
 
     install -Dm0644 {${desktopItem},$out}/share/applications/vieb.desktop
 
