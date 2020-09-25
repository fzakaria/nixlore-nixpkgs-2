From: "Dan Callahan" <dan.callahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] digikam: unbreak media playback
Date: Fri, 25 Sep 2020 20:56:05 +0000
Message-ID: <98796.patch.c4c101e41410@nixpkgs.nixlore.dev>
In-Reply-To: <98796@nixpkgs.nixlore.dev>
References: <98796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98796/commits/c4c101e41410689ffbbb04dbd36c0e6ea7e18c16
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch re-adds libqtav to digikam's list of dependencies, restoring
support for video playback in the application.
This effectively reverts commit 5194e7c0cbb4601df1a57531bf5955c35bbf4314
---
 pkgs/applications/graphics/digikam/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/digikam/default.nix b/pkgs/applications/graphics/digikam/default.nix
index 2c0dbd5f3f0a..cdd428a29c7d 100644
--- a/pkgs/applications/graphics/digikam/default.nix
+++ b/pkgs/applications/graphics/digikam/default.nix
@@ -32,6 +32,7 @@
 , libkipi
 , libksane
 , liblqr1
+, libqtav
 , libusb1
 , marble
 , libGL
@@ -72,6 +73,7 @@ mkDerivation rec {
     libkipi
     libksane
     liblqr1
+    libqtav
     libusb1
     libGL
     libGLU
