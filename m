From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/28] direnv: fix typo
Date: Mon, 25 Jan 2021 12:11:02 +0000
Message-ID: <110762.patch.df2940423113@nixpkgs.nixlore.dev>
In-Reply-To: <110762@nixpkgs.nixlore.dev>
References: <110762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110762/commits/df2940423113ef5dcf4beeb161a08bc680e874cd
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: sterni <sternenseemann@systemli.org>
---
 pkgs/tools/misc/direnv/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/direnv/default.nix b/pkgs/tools/misc/direnv/default.nix
index a4b4ef0ad356..bb274e2e08cf 100644
--- a/pkgs/tools/misc/direnv/default.nix
+++ b/pkgs/tools/misc/direnv/default.nix
@@ -30,7 +30,7 @@ buildGoModule rec {
         ${lib.concatMapStrings
     (
         sh: ''
-          $out/bin/direnv hook ${sh} > $${sh}_interactiveShellInit
+          $out/bin/direnv hook ${sh} > ''$${sh}_interactiveShellInit
         ''
       )
     shells}
