From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ungoogled-chromium: name -> pname
Date: Fri, 24 Sep 2021 22:16:56 +0000
Message-ID: <139358.patch.0f19ca835bbf@nixpkgs.nixlore.dev>
In-Reply-To: <139358@nixpkgs.nixlore.dev>
References: <139358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139358/commits/0f19ca835bbf2d262873d70d1474476557b50db6
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A partial backport of e4e631ebb81 to keep the diff minimal.
---
 pkgs/applications/networking/browsers/chromium/ungoogled.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/ungoogled.nix b/pkgs/applications/networking/browsers/chromium/ungoogled.nix
index 299b19f2f4f6..a8e84dae196d 100644
--- a/pkgs/applications/networking/browsers/chromium/ungoogled.nix
+++ b/pkgs/applications/networking/browsers/chromium/ungoogled.nix
@@ -10,7 +10,7 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "ungoogled-chromium-${version}";
+  pname = "ungoogled-chromium";
 
   version = rev;
 
