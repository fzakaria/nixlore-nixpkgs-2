From: "veleth" <llathasa@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] disfetch: change homepage
Date: Tue, 10 Aug 2021 13:24:32 +0000
Message-ID: <133377.patch.578ae4fdc8fe@nixpkgs.nixlore.dev>
In-Reply-To: <133377@nixpkgs.nixlore.dev>
References: <133377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133377/commits/578ae4fdc8fe6dc4965c405c5fd58c22654e5e3e
X-GitHub-Login: q60
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/disfetch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/disfetch/default.nix b/pkgs/tools/misc/disfetch/default.nix
index 321b88db6538..1e6c466d8f39 100644
--- a/pkgs/tools/misc/disfetch/default.nix
+++ b/pkgs/tools/misc/disfetch/default.nix
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Yet another *nix distro fetching program, but less complex";
-    homepage = "https://github.com/llathasa-veleth/disfetch";
+    homepage = "https://github.com/q60/disfetch";
     license = licenses.mit;
     platforms = platforms.all;
     maintainers = [ maintainers.vel ];
