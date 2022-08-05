From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/firefox: use pname to identify tested package
Date: Fri, 05 Aug 2022 22:50:27 +0000
Message-ID: <185323.patch.a65e6b08c53f@nixpkgs.nixlore.dev>
In-Reply-To: <185323@nixpkgs.nixlore.dev>
References: <185323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185323/commits/a65e6b08c53f2c2c6c8e6c1af9feea31197dd750
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/firefox.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/firefox.nix b/nixos/tests/firefox.nix
index 9bb78a97f36d..3f9cea6662fb 100644
--- a/nixos/tests/firefox.nix
+++ b/nixos/tests/firefox.nix
@@ -8,7 +8,7 @@ let firefoxPackage' = firefoxPackage.override (args: {
 
 in
 {
-  name = firefoxPackage'.unwrapped.binaryName;
+  name = firefoxPackage'.unwrapped.pname;
   meta = with pkgs.lib.maintainers; {
     maintainers = [ eelco shlevy ];
   };
