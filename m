From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] masterpdfeditor: mark as broken, drop myself from maintainers
Date: Fri, 02 Jul 2021 06:16:01 +0000
Message-ID: <128941.patch.3f60593bba2f@nixpkgs.nixlore.dev>
In-Reply-To: <128941@nixpkgs.nixlore.dev>
References: <128941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128941/commits/3f60593bba2fa1e846b9d5a37226738a292462f7
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream seems have (re)moved their tarballs, thus causing the build to
fail.

I haven't been using this enough frequently to call myself a maintainer,
so I'll remove myself from that list, too.
---
 pkgs/applications/misc/masterpdfeditor/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/masterpdfeditor/default.nix b/pkgs/applications/misc/masterpdfeditor/default.nix
index 2fd217e3cd6a..72028478e6ee 100644
--- a/pkgs/applications/misc/masterpdfeditor/default.nix
+++ b/pkgs/applications/misc/masterpdfeditor/default.nix
@@ -41,6 +41,7 @@ stdenv.mkDerivation rec {
     homepage = "https://code-industry.net/free-pdf-editor/";
     license = licenses.unfreeRedistributable;
     platforms = with platforms; [ "x86_64-linux" ];
-    maintainers = with maintainers; [ cmcdragonkai flokli ];
+    broken = true;
+    maintainers = with maintainers; [ cmcdragonkai ];
   };
 }
