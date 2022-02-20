From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/graphics/weylus/default.nix
Date: Sun, 20 Feb 2022 12:13:35 +0000
Message-ID: <161052.patch.72902b24f43c@nixpkgs.nixlore.dev>
In-Reply-To: <161052@nixpkgs.nixlore.dev>
References: <161052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161052/commits/72902b24f43c38fec8168e46d58cb9a9ccc30de7
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/weylus/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/graphics/weylus/default.nix b/pkgs/applications/graphics/weylus/default.nix
index 456e2cf32ffc..7965f8241253 100644
--- a/pkgs/applications/graphics/weylus/default.nix
+++ b/pkgs/applications/graphics/weylus/default.nix
@@ -39,6 +39,7 @@ rustPlatform.buildRustPackage rec {
     ApplicationServices
     Carbon
     Cocoa
+    VideoToolbox
   ] ++ lib.optionals stdenv.isLinux [
     dbus
     libva
