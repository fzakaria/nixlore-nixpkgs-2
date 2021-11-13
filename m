From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bespokesynth: fixup trailing whitespace
Date: Sat, 13 Nov 2021 15:55:19 +0000
Message-ID: <145766.patch.cacb8de58f35@nixpkgs.nixlore.dev>
In-Reply-To: <145766@nixpkgs.nixlore.dev>
References: <145766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145766/commits/cacb8de58f3553470f84800390aff1fc616b625b
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/bespokesynth/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/bespokesynth/default.nix b/pkgs/applications/audio/bespokesynth/default.nix
index 51d27224e315..e8d2ada38783 100644
--- a/pkgs/applications/audio/bespokesynth/default.nix
+++ b/pkgs/applications/audio/bespokesynth/default.nix
@@ -108,7 +108,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/awwbees/BespokeSynth";
     license = with licenses; [
       gpl3Plus
-      
+
       # This package is unfree and not distributable due to the license of VST2.
       # see #145607
       unfree
