From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/22] usbguard: unvendor pegtl
Date: Sat, 07 May 2022 09:39:12 +0000
Message-ID: <171934.patch.f8909e8bbd55@nixpkgs.nixlore.dev>
In-Reply-To: <171934@nixpkgs.nixlore.dev>
References: <171934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171934/commits/f8909e8bbd55b82a2efe083cf0e41f1e080e7cad
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/usbguard/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/usbguard/default.nix b/pkgs/os-specific/linux/usbguard/default.nix
index 35505af5a1ed..0a4e08cddf0d 100644
--- a/pkgs/os-specific/linux/usbguard/default.nix
+++ b/pkgs/os-specific/linux/usbguard/default.nix
@@ -14,6 +14,7 @@
 , libcap_ng
 , libqb
 , libseccomp
+, pegtl
 , polkit
 , protobuf
 , audit
@@ -51,6 +52,7 @@ stdenv.mkDerivation rec {
     libcap_ng
     libqb
     libseccomp
+    pegtl
     polkit
     protobuf
     audit
@@ -60,7 +62,6 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--with-bundled-catch"
-    "--with-bundled-pegtl"
     "--with-dbus"
     "--with-polkit"
   ]
