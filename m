From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wslu: add changelog to meta
Date: Fri, 30 Dec 2022 02:16:37 +0000
Message-ID: <208305.patch.a8bb3404ec56@nixpkgs.nixlore.dev>
In-Reply-To: <208305@nixpkgs.nixlore.dev>
References: <208305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208305/commits/a8bb3404ec561bd63ebb34a9f7c7eb6d56e149fd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/wslu/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/system/wslu/default.nix b/pkgs/tools/system/wslu/default.nix
index a1911c8e9c09..596c722bb3df 100644
--- a/pkgs/tools/system/wslu/default.nix
+++ b/pkgs/tools/system/wslu/default.nix
@@ -1,4 +1,7 @@
-{ lib, stdenv, fetchFromGitHub }:
+{ lib
+, stdenv
+, fetchFromGitHub
+}:
 
 stdenv.mkDerivation rec {
   pname = "wslu";
@@ -16,6 +19,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "A collection of utilities for Windows 10 Linux Subsystems";
     homepage = "https://github.com/wslutilities/wslu";
+    changelog = "https://github.com/wslutilities/wslu/releases/tag/v${version}";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ jamiemagee ];
     platforms = platforms.linux;
