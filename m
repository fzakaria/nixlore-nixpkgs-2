From: =?utf-8?q?Eduardo_S=C3=A1nchez_Mu=C3=B1oz?= <esm@eduardosm.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] volk: remove unused argument
Date: Mon, 28 Jun 2021 11:32:19 +0000
Message-ID: <128494.patch.a8c0b77793f9@nixpkgs.nixlore.dev>
In-Reply-To: <128494@nixpkgs.nixlore.dev>
References: <128494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128494/commits/a8c0b77793f90283b9e652504de63f8086d98c14
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/volk/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/libraries/volk/default.nix b/pkgs/development/libraries/volk/default.nix
index 34f7a7d8a8e1..3a26344d1552 100644
--- a/pkgs/development/libraries/volk/default.nix
+++ b/pkgs/development/libraries/volk/default.nix
@@ -2,7 +2,6 @@
 , lib
 , fetchFromGitHub
 , cmake
-, cppunit
 , python3
 , enableModTool ? true
 , removeReferencesTo
