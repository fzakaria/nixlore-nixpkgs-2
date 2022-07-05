From: "Claudio Bley" <claudio.bley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wtf: Set `meta.mainProgram` to "wtfutil"
Date: Tue, 05 Jul 2022 15:44:33 +0000
Message-ID: <180248.patch.a7332a4ea2e6@nixpkgs.nixlore.dev>
In-Reply-To: <180248@nixpkgs.nixlore.dev>
References: <180248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180248/commits/a7332a4ea2e63478b5744acd481c26f0b0751768
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows one to `nix run nixpkgs#wtf`.
---
 pkgs/applications/misc/wtf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/wtf/default.nix b/pkgs/applications/misc/wtf/default.nix
index e29d58039a04..0ba8c5a97ad9 100644
--- a/pkgs/applications/misc/wtf/default.nix
+++ b/pkgs/applications/misc/wtf/default.nix
@@ -38,6 +38,7 @@ buildGoModule rec {
     changelog = "https://github.com/wtfutil/wtf/raw/v${version}/CHANGELOG.md";
     license = licenses.mpl20;
     maintainers = with maintainers; [ kalbasit ];
+    mainProgram = "wtfutil";
     platforms = platforms.linux ++ platforms.darwin;
     broken = stdenv.isDarwin;
   };
