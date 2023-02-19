From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/31] salve-mundi.nix: Explain what the file is for
Date: Sun, 19 Feb 2023 23:31:17 +0000
Message-ID: <217243.patch.c09aa935a123@nixpkgs.nixlore.dev>
In-Reply-To: <217243@nixpkgs.nixlore.dev>
References: <217243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217243/commits/c09aa935a1232b82c8eeee83eaba3a991e7f4ebf
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hello/salve-mundi.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/misc/hello/salve-mundi.nix b/pkgs/applications/misc/hello/salve-mundi.nix
index d88994cde345..b2335d46f28f 100644
--- a/pkgs/applications/misc/hello/salve-mundi.nix
+++ b/pkgs/applications/misc/hello/salve-mundi.nix
@@ -1,3 +1,8 @@
+/*
+  This file showcases various techniques and features of Nixpkgs, whereas the
+  regular hello serves as more of an introductory package definition.
+  Salve mundi is latin for hello world.
+*/
 { callPackage
 , lib
 , stdenv
