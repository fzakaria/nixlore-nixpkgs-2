From: "Tom Hall" <tahall256@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kalendar: Remove unused fetchFromGitLab
Date: Sun, 23 Apr 2023 14:22:26 +0000
Message-ID: <227815.patch.3bacc8d58497@nixpkgs.nixlore.dev>
In-Reply-To: <227815@nixpkgs.nixlore.dev>
References: <227815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227815/commits/3bacc8d58497ccc83477dee8929db51fc453ce8a
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hasn't been needed since it moved into pkgs/applications/kde
---
 pkgs/applications/kde/kalendar.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/kde/kalendar.nix b/pkgs/applications/kde/kalendar.nix
index 1bf6f3d1e139..30303cc497b2 100644
--- a/pkgs/applications/kde/kalendar.nix
+++ b/pkgs/applications/kde/kalendar.nix
@@ -1,6 +1,5 @@
 { lib
 , mkDerivation
-, fetchFromGitLab
 , cmake
 , extra-cmake-modules
 , makeWrapper
