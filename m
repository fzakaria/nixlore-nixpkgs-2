From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/tools/misc/picocom/default.nix
Date: Tue, 22 Dec 2020 08:19:25 +0000
Message-ID: <107379.patch.83e77c17d5c3@nixpkgs.nixlore.dev>
In-Reply-To: <107379@nixpkgs.nixlore.dev>
References: <107379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107379/commits/83e77c17d5c3e52c64e6d4dd58d7ff1ad2b99d3b
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/misc/picocom/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/picocom/default.nix b/pkgs/tools/misc/picocom/default.nix
index 9058f15f5ebf..420e5b022cb2 100644
--- a/pkgs/tools/misc/picocom/default.nix
+++ b/pkgs/tools/misc/picocom/default.nix
@@ -2,7 +2,7 @@
 , fetchFromGitHub
 , installShellFiles
 , lrzsz
-, IOKit ? null
+, IOKit
 }:
 
 assert stdenv.isDarwin -> IOKit != null;
