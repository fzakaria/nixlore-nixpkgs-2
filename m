From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/tools/networking/goflow2/default.nix
Date: Wed, 17 May 2023 13:32:57 +0000
Message-ID: <232430.patch.f4924a07589f@nixpkgs.nixlore.dev>
In-Reply-To: <232430@nixpkgs.nixlore.dev>
References: <232430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232430/commits/f4924a07589fdd432958e7af3919275d17ba1dcf
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: figsoda <figsoda@pm.me>
---
 pkgs/tools/networking/goflow2/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/networking/goflow2/default.nix b/pkgs/tools/networking/goflow2/default.nix
index ecffb46b54ee..f77ca9e7981e 100644
--- a/pkgs/tools/networking/goflow2/default.nix
+++ b/pkgs/tools/networking/goflow2/default.nix
@@ -27,6 +27,5 @@ buildGoModule rec {
     homepage = "https://github.com/netsampler/goflow2";
     license = licenses.bsd3;
     maintainers = with maintainers; [ yuka ];
-    platforms = platforms.all;
   };
 }
