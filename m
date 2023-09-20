From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fend: add mainProgram
Date: Wed, 20 Sep 2023 17:41:48 +0000
Message-ID: <256334.patch.a0a59a8131a7@nixpkgs.nixlore.dev>
In-Reply-To: <256334@nixpkgs.nixlore.dev>
References: <256334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256334/commits/a0a59a8131a7be8e2a98a5dc82610eab9cb0e117
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/fend/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/fend/default.nix b/pkgs/tools/misc/fend/default.nix
index ad65708b4356..091f4e16e887 100644
--- a/pkgs/tools/misc/fend/default.nix
+++ b/pkgs/tools/misc/fend/default.nix
@@ -43,5 +43,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/printfn/fend";
     license = licenses.mit;
     maintainers = with maintainers; [ djanatyn ];
+    mainProgram = "fend";
   };
 }
