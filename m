From: "Tristan Pinaudeau" <tristan@tic.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] Update pkgs/development/tools/mdfmt/default.nix
Date: Tue, 23 Aug 2022 15:35:34 +0000
Message-ID: <188040.patch.4351b3f49b0f@nixpkgs.nixlore.dev>
In-Reply-To: <188040@nixpkgs.nixlore.dev>
References: <188040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188040/commits/4351b3f49b0f04489cb04012e639b322c352bd07
X-GitHub-Login: 0b11stan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
---
 pkgs/development/tools/mdfmt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/mdfmt/default.nix b/pkgs/development/tools/mdfmt/default.nix
index fe33701f07e6..1a37725161bd 100644
--- a/pkgs/development/tools/mdfmt/default.nix
+++ b/pkgs/development/tools/mdfmt/default.nix
@@ -20,6 +20,6 @@ buildGoModule rec {
     description = "Like gofmt, but for Markdown with front matter";
     homepage = "https://github.com/moorereason/mdfmt";
     license = licenses.mit;
-    maintainers = with maintainers; [Ob11stan];
+    maintainers = with maintainers; [ Ob11stan ];
   };
 }
