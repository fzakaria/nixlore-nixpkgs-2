From: "Dmitry Bogatov" <git#v1@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libdeflate: add myself as maintainer of the package
Date: Wed, 03 Nov 2021 12:40:20 +0000
Message-ID: <144438.patch.fd2eefbd8629@nixpkgs.nixlore.dev>
In-Reply-To: <144438@nixpkgs.nixlore.dev>
References: <144438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144438/commits/fd2eefbd8629981b70fc77eddab2c5776031b56a
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not really interested in maintaining package pe-se, but since static
version of it is a dependency of something I care about, I want to subscribe
to all changes that can potentially break it.
---
 pkgs/development/libraries/libdeflate/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libdeflate/default.nix b/pkgs/development/libraries/libdeflate/default.nix
index cfe8a57daad7..449a3d309cd1 100644
--- a/pkgs/development/libraries/libdeflate/default.nix
+++ b/pkgs/development/libraries/libdeflate/default.nix
@@ -38,6 +38,6 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     homepage = "https://github.com/ebiggers/libdeflate";
     platforms = platforms.unix;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = with maintainers; [ orivej kaction ];
   };
 }
