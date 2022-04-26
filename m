From: =?utf-8?q?L=C3=A9o_Gaspard?= <github@leo.gaspard.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add comment to remember the linked PR
Date: Tue, 26 Apr 2022 06:28:38 +0000
Message-ID: <170379.patch.118484bc18ae@nixpkgs.nixlore.dev>
In-Reply-To: <170379@nixpkgs.nixlore.dev>
References: <170379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170379/commits/118484bc18aea24f7d3feed64096b982ee3d8812
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/opensmtpd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/mail/opensmtpd/default.nix b/pkgs/servers/mail/opensmtpd/default.nix
index bc309a209c8a..5f36b139781b 100644
--- a/pkgs/servers/mail/opensmtpd/default.nix
+++ b/pkgs/servers/mail/opensmtpd/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./proc_path.diff # TODO: upstream to OpenSMTPD, see https://github.com/NixOS/nixpkgs/issues/54045
-    ./cross_fix.diff
+    ./cross_fix.diff # TODO: remove when https://github.com/OpenSMTPD/OpenSMTPD/pull/1177 will have made it into a release
   ];
 
   # See https://github.com/OpenSMTPD/OpenSMTPD/issues/885 for the `sh bootstrap`
