From: "Luis Hebendanz" <luis.nixos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Update pkgs/applications/networking/browsers/firefox/wrapper.nix
Date: Sun, 28 Jun 2020 14:18:17 +0000
Message-ID: <91724.patch.cc421679e264@nixpkgs.nixlore.dev>
In-Reply-To: <91724@nixpkgs.nixlore.dev>
References: <91724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91724/commits/cc421679e2640f08ef2433504c03fedc3eaac857
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 pkgs/applications/networking/browsers/firefox/wrapper.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
index a95e871b3069..674ca3c86c9f 100644
--- a/pkgs/applications/networking/browsers/firefox/wrapper.nix
+++ b/pkgs/applications/networking/browsers/firefox/wrapper.nix
@@ -36,7 +36,7 @@ let
 
     ## Following options are needed for extra prefs & policies
     # For more information about anti tracking (german website)
-    # vist https://wiki.kairaven.de/open/app/firefo
+    # visit https://wiki.kairaven.de/open/app/firefox
     , extraPrefs ? ""
     # For more information about policies visit
     # https://github.com/mozilla/policy-templates#enterprisepoliciesenabled
