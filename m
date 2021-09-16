From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ventoy-bin:_1.0.51_=E2=86=92_1.0.52?=
Date: Thu, 16 Sep 2021 04:08:06 +0000
Message-ID: <138094.patch.4f20984a1509@nixpkgs.nixlore.dev>
In-Reply-To: <138094@nixpkgs.nixlore.dev>
References: <138094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138094/commits/4f20984a15092ad0b14d82996bb5dc20288272f8
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

catch up to upstream
---
 pkgs/tools/cd-dvd/ventoy-bin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/cd-dvd/ventoy-bin/default.nix b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
index 334b3abdfc95..cd94a5cd895e 100644
--- a/pkgs/tools/cd-dvd/ventoy-bin/default.nix
+++ b/pkgs/tools/cd-dvd/ventoy-bin/default.nix
@@ -11,7 +11,7 @@ let arch = {
 }.${stdenv.hostPlatform.system} or (throw "Unsupported platform ${stdenv.hostPlatform.system}");
 in stdenv.mkDerivation rec {
   pname = "ventoy-bin";
-  version = "1.0.51";
+  version = "1.0.52";
 
   nativeBuildInputs = [ autoPatchelfHook makeWrapper ];
   buildInputs = [ hexdump exfat dosfstools e2fsprogs xz util-linux bash parted ];
