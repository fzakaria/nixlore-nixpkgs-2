From: "Michael Francis" <edude03@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] remove whitespace
Date: Fri, 26 Mar 2021 14:56:37 +0000
Message-ID: <117702.patch.0c7972468056@nixpkgs.nixlore.dev>
In-Reply-To: <117702@nixpkgs.nixlore.dev>
References: <117702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117702/commits/0c79724680562d9f3533d65a78d64efd454a7b42
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem-config/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index a56ada736331..8c7e7307cb63 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -378,7 +378,7 @@ in
       export HOME=$TMPDIR
     '';
   };
-  
+
   mimemagic = attrs: {
     FREEDESKTOP_MIME_TYPES_PATH="${shared-mime-info}";
   };
