From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: mark linux-only packages
Date: Thu, 13 May 2021 09:32:36 +0000
Message-ID: <122806.patch.bc2528b6abed@nixpkgs.nixlore.dev>
In-Reply-To: <122806@nixpkgs.nixlore.dev>
References: <122806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122806/commits/bc2528b6abed424327ac47531fa7f0430398c32f
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../configuration-hackage2nix/main.yaml             | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 832bd87009dd..8613132614e5 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -345,6 +345,19 @@ unsupported-platforms:
   xmobar:                                       [ x86_64-darwin ]
   xmonad-extras:                                [ x86_64-darwin ]
   xmonad-volume:                                [ x86_64-darwin ]
+  # No specific Darwin support.
+  honk:                                         [ x86_64-darwin ]
+  Unixutils-shadow:                             [ x86_64-darwin ]
+  # Linux-only by design.
+  follow-file:                                  [ x86_64-darwin ]
+  hinotify-bytestring:                          [ x86_64-darwin ]
+  linux-evdev:                                  [ x86_64-darwin ]
+  linux-file-extents:                           [ x86_64-darwin ]
+  linux-inotify:                                [ x86_64-darwin ]
+  linux-mount:                                  [ x86_64-darwin ]
+  linux-namespaces:                             [ x86_64-darwin ]
+  netlink:                                      [ x86_64-darwin ]
+  parport:                                      [ x86_64-darwin ]
 
 dont-distribute-packages:
   # Depends on shine, which is a ghcjs project.
