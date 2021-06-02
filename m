From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/24] typedb: updated hash of darwin sources
Date: Wed, 02 Jun 2021 09:35:40 +0000
Message-ID: <125350.patch.a774de59a858@nixpkgs.nixlore.dev>
In-Reply-To: <125350@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350/commits/a774de59a858769c78aada9fe9d53ab65e4da84f
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/typedb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
index 78f7b0dcae2a..5bd076e449a7 100644
--- a/pkgs/servers/typedb/default.nix
+++ b/pkgs/servers/typedb/default.nix
@@ -14,7 +14,7 @@ let
     x86_64-darwin = {
       src = fetchzip {
         url = "https://github.com/vaticle/typedb/releases/download/2.1.1/typedb-all-mac-2.1.1.zip";
-        sha256 = "16hlfy6kh2rnvcralz206q13mghb0rv8wazpg6q3h324p5rdys54";
+        sha256 = "1njvssv9h0m13jz0ims96nfl1fjyk7lv8jdb6apcqpbkw7ykz8h8";
       };
       dir = "typedb-all-mac-${typedbVersion}";
     };
