From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] stdenv: fix allowed requisites for darwin
Date: Tue, 27 Jul 2021 12:27:09 +0000
Message-ID: <131676.patch.ce9ffa97e289@nixpkgs.nixlore.dev>
In-Reply-To: <131676@nixpkgs.nixlore.dev>
References: <131676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131676/commits/ce9ffa97e289fe03f5d82f7b5494297a9ca40a79
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/darwin/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 24ad0cb6959f..37faf08056a3 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -576,6 +576,8 @@ rec {
           xz.bin
           xz.out
           bash
+          burning-oil
+          oil-uninteractive
           zlib
           libxml2.out
           curl.out
