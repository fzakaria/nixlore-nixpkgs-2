From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] visidata: add changelog
Date: Wed, 31 Mar 2021 21:22:25 +0000
Message-ID: <118172.patch.4af272925e09@nixpkgs.nixlore.dev>
In-Reply-To: <118172@nixpkgs.nixlore.dev>
References: <118172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118172/commits/4af272925e09ddf10ce5ba6413a67058e2c28b1b
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/visidata/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/visidata/default.nix b/pkgs/applications/misc/visidata/default.nix
index b7f9d6ca1a66..bad6f35d4792 100644
--- a/pkgs/applications/misc/visidata/default.nix
+++ b/pkgs/applications/misc/visidata/default.nix
@@ -46,5 +46,6 @@ buildPythonApplication rec {
     maintainers = [ lib.maintainers.raskin ];
     platforms = with lib.platforms; linux ++ darwin;
     homepage = "http://visidata.org/";
+    changelog = "https://github.com/saulpw/visidata/blob/v${version}/CHANGELOG.md";
   };
 }
