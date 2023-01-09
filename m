From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] .github/labeler.yml: label Lumina pull requests
Date: Mon, 09 Jan 2023 20:57:16 +0000
Message-ID: <209940.patch.92983f9834a2@nixpkgs.nixlore.dev>
In-Reply-To: <209940@nixpkgs.nixlore.dev>
References: <209940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209940/commits/92983f9834a2797d8238e57a7ee05f212a815766
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/labeler.yml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/.github/labeler.yml b/.github/labeler.yml
index 24385ce95e9e..8d011a4c90a4 100644
--- a/.github/labeler.yml
+++ b/.github/labeler.yml
@@ -70,6 +70,9 @@
   - pkgs/development/lua-modules/**/*
   - pkgs/top-level/lua-packages.nix
 
+"6.topic: Lumina DE":
+  - nixos/modules/services/x11/desktop-managers/lumina.nix
+  - pkgs/desktops/lumina/**/*
 "6.topic: mate":
   - nixos/modules/services/x11/desktop-managers/mate.nix
   - nixos/tests/mate.nix
