From: "Andrew Kvalheim" <Andrew@Kvalhe.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brscan4-etc-files: rename name to pname&version
Date: Mon, 24 Oct 2022 20:24:27 +0000
Message-ID: <197616.patch.59938b4dae52@nixpkgs.nixlore.dev>
In-Reply-To: <197616@nixpkgs.nixlore.dev>
References: <197616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197616/commits/59938b4dae52a308cb29424f72cd67c78a42ae86
X-GitHub-Login: AndrewKvalheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re #103997
---
 .../hardware/sane_extra_backends/brscan4_etc_files.nix         | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/sane_extra_backends/brscan4_etc_files.nix b/nixos/modules/services/hardware/sane_extra_backends/brscan4_etc_files.nix
index 9d083a615a2c..f76ab701c5b9 100644
--- a/nixos/modules/services/hardware/sane_extra_backends/brscan4_etc_files.nix
+++ b/nixos/modules/services/hardware/sane_extra_backends/brscan4_etc_files.nix
@@ -33,7 +33,8 @@ in
 
 stdenv.mkDerivation {
 
-  name = "brscan4-etc-files-0.4.3-3";
+  pname = "brscan4-etc-files";
+  version = "0.4.3-3";
   src = "${brscan4}/opt/brother/scanner/brscan4";
 
   nativeBuildInputs = [ brscan4 ];
