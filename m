From: "upkeep-bot" <foo@bar.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscodium: 1.52.1 -> 1.53.1
Date: Wed, 10 Feb 2021 12:12:48 +0000
Message-ID: <112646.patch.14a56bb64682@nixpkgs.nixlore.dev>
In-Reply-To: <112646@nixpkgs.nixlore.dev>
References: <112646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112646/commits/14a56bb64682d8e72a59de0d3ab73393cf2a8cb0
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/vscodium.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
index 7034dc76868e..154024e53d7e 100644
--- a/pkgs/applications/editors/vscode/vscodium.nix
+++ b/pkgs/applications/editors/vscode/vscodium.nix
@@ -13,10 +13,10 @@ let
   archive_fmt = if system == "x86_64-darwin" then "zip" else "tar.gz";
 
   sha256 = {
-    x86_64-linux = "1ckg279vvg8h1n8ippa9vlyw4vk3frinb6fvvi47zggs31168m7b";
-    x86_64-darwin = "168g34v2b8r1pdbnqrs0c0k9aa60n5rspixziywnq7m61i23nlgd";
-    aarch64-linux = "1cd4sg6k7sqmj3yzmprq1rz928bvc3zrch8agfd8zfap1d6nfaal";
-    armv7l-linux = "0f8z4lws027dyqhcrkzm9rvifwid5m0icprg0xk01l7y18n3q923";
+    x86_64-linux = "0yxcs2j5pv5abh1338mp262gc42grf1fqpjj4gqif9pxw6bnghxn";
+    x86_64-darwin = "1g3ldwjgy7kwkabl67sbmpj7ysgjd65gb9b853z212lkkq43lia1";
+    aarch64-linux = "1i4ppsjm6fciddaqkigla1z8dk160mzqd6ni70qid5ll29wpr5vn";
+    armv7l-linux = "1pkx34bcpr2wm2a9kkwrsxxl5zxaw3v3ijg5kbq2nfg9p9sqh2fc";
   }.${system};
 
   sourceRoot = {
@@ -33,7 +33,7 @@ in
 
     # Please backport all compatible updates to the stable release.
     # This is important for the extension ecosystem.
-    version = "1.52.1";
+    version = "1.53.1";
     pname = "vscodium";
 
     executableName = "codium";
