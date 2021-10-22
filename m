From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] build-support/docker: remove toplevel system attr
Date: Fri, 22 Oct 2021 23:43:00 +0000
Message-ID: <142616.patch.aed6bb336ecf@nixpkgs.nixlore.dev>
In-Reply-To: <142616@nixpkgs.nixlore.dev>
References: <142616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142616/commits/aed6bb336ecf85d85acfd79f21054eb4ec288de7
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/docker/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
index a42b025bc7f2..dcfa5ec593d1 100644
--- a/pkgs/build-support/docker/default.nix
+++ b/pkgs/build-support/docker/default.nix
@@ -31,8 +31,6 @@
 , writeText
 , writeTextDir
 , writePython3
-, system
-, # Note: This is the cross system we're compiling for
 }:
 
 let
