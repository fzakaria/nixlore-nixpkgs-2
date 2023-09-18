From: "Jack Maloney" <jack@maloney.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] less: add meta.mainProgram
Date: Mon, 18 Sep 2023 22:13:13 +0000
Message-ID: <255980.patch.eb89ebaa823d@nixpkgs.nixlore.dev>
In-Reply-To: <255980@nixpkgs.nixlore.dev>
References: <255980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255980/commits/eb89ebaa823d6815d2bf0372d684d079667dcec0
X-GitHub-Login: jmmaloney4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/less/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/less/default.nix b/pkgs/tools/misc/less/default.nix
index 76b057235360..4e75e16b233f 100644
--- a/pkgs/tools/misc/less/default.nix
+++ b/pkgs/tools/misc/less/default.nix
@@ -33,5 +33,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ eelco dtzWill ];
+    mainProgram = "less";
   };
 }
