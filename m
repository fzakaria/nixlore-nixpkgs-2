From: "feliciss" <22887031+feliciss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Remove broken link on Darwin.
Date: Sun, 22 Jan 2023 01:11:27 +0000
Message-ID: <212023.patch.54280922ebc5@nixpkgs.nixlore.dev>
In-Reply-To: <212023@nixpkgs.nixlore.dev>
References: <212023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212023/commits/54280922ebc520efe5980f5031602176c4f1d8ef
X-GitHub-Login: ghpZ54K8ZRwU62zGVSePPs97yAv9swuAY0mVDR4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As resolved on the thread.
---
 pkgs/applications/misc/keepassx/community.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/keepassx/community.nix b/pkgs/applications/misc/keepassx/community.nix
index 258a2a51e72d..6b2741afba29 100644
--- a/pkgs/applications/misc/keepassx/community.nix
+++ b/pkgs/applications/misc/keepassx/community.nix
@@ -128,6 +128,5 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [ jonafato turion srapenne ];
     platforms = platforms.linux ++ platforms.darwin;
-    broken = stdenv.isDarwin;  # see to https://github.com/NixOS/nixpkgs/issues/172165
   };
 }
