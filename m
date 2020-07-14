From: "Patrick Gaskin" <patrick@pgaskin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kepubify: Update my GitHub username
Date: Tue, 14 Jul 2020 20:41:16 +0000
Message-ID: <93147.patch.f891e23a1467@nixpkgs.nixlore.dev>
In-Reply-To: <93147@nixpkgs.nixlore.dev>
References: <93147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93147/commits/f891e23a1467e34df2fb66d7d3fdc888c2af826e
X-GitHub-Login: pgaskin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/kepubify/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/kepubify/default.nix b/pkgs/tools/misc/kepubify/default.nix
index 30c648ba1247..b97c5534be41 100644
--- a/pkgs/tools/misc/kepubify/default.nix
+++ b/pkgs/tools/misc/kepubify/default.nix
@@ -5,7 +5,7 @@ buildGoModule rec {
   version = "3.1.3";
 
   src = fetchFromGitHub {
-    owner = "geek1011";
+    owner = "pgaskin";
     repo = pname;
     rev = "v${version}";
     sha256 = "1fd7w9cmdca6ivppmpn5bkqxmz50xgihrm2pbz6h8jf92i485md0";
@@ -23,4 +23,4 @@ buildGoModule rec {
     license = licenses.mit;
     maintainers = with maintainers; [ zowoq ];
   };
-}
\ No newline at end of file
+}
