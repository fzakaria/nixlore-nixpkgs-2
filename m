From: "upkeep-bot" <foo@bar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscodium: 1.52.1 -> 1.53.0
Date: Mon, 08 Feb 2021 00:18:35 +0000
Message-ID: <112350.patch.d5b5afc4e400@nixpkgs.nixlore.dev>
In-Reply-To: <112350@nixpkgs.nixlore.dev>
References: <112350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112350/commits/d5b5afc4e4001ca6f3fe9c0e28cb1d7232614522
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscodium.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index cae161106151..d54c6ea593f4 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -13,10 +13,10 @@ let
   archive_fmt = if system == "x86_64-darwin" then "zip" else "tar.gz";
 
   sha256 = {
-    x86_64-linux = "1ckg279vvg8h1n8ippa9vlyw4vk3frinb6fvvi47zggs31168m7b";
-    x86_64-darwin = "168g34v2b8r1pdbnqrs0c0k9aa60n5rspixziywnq7m61i23nlgd";
-    aarch64-linux = "1cd4sg6k7sqmj3yzmprq1rz928bvc3zrch8agfd8zfap1d6nfaal";
-    armv7l-linux = "0f8z4lws027dyqhcrkzm9rvifwid5m0icprg0xk01l7y18n3q923";
+    x86_64-linux = "16k2v7vfn3yshgiga9zlwrczr3168wiachbj5vvfw1ml4hwww7hk";
+    x86_64-darwin = "0k0q97n1k38w3hc68lrx94faq98bj4b8ld7rn96kr954kgjlyvrd";
+    aarch64-linux = "1brp2xsv9pwgjcx0hvxkk5zkck4d13nb3m6x6x0k29l4d5z04vym";
+    armv7l-linux = "143qr18w8vx8i2pj97bhgsw53bvsd78b6scfqfls76fkl9a7dpa8";
   }.${system};
 
   sourceRoot = {
@@ -33,7 +33,7 @@ in
 
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
-    version = "1.52.1";
+    version = "1.53.0";
     pname = "vscodium";
 
     executableName = "codium";
