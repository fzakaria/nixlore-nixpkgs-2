From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] asciigraph: maintainers
Date: Mon, 09 Nov 2020 07:23:42 +0000
Message-ID: <103184.patch.a21867c0f874@nixpkgs.nixlore.dev>
In-Reply-To: <103184@nixpkgs.nixlore.dev>
References: <103184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103184/commits/a21867c0f8745a9bac3e0a079e2522f9a4a2eb95
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: zowoq <59103226+zowoq@users.noreply.github.com>
---
 pkgs/tools/text/asciigraph/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/asciigraph/default.nix b/pkgs/tools/text/asciigraph/default.nix
index ecd9bc0f6ee6..79d8c9079c79 100644
--- a/pkgs/tools/text/asciigraph/default.nix
+++ b/pkgs/tools/text/asciigraph/default.nix
@@ -17,6 +17,6 @@ buildGoPackage rec {
     homepage = "https://github.com/guptarohit/asciigraph";
     description = "Lightweight ASCII line graph ╭┈╯ command line app";
     license = licenses.bsd3;
-    maintainers = maintainers.mmahut;
+    maintainers = [ maintainers.mmahut ];
   };
 }
