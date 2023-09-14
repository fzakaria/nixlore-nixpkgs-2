From: "Valentin Gagarin" <valentin@fricklerhandwerk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] don't introduce new information
Date: Thu, 14 Sep 2023 15:03:58 +0000
Message-ID: <255131.patch.ad3a8c4b6c71@nixpkgs.nixlore.dev>
In-Reply-To: <255131@nixpkgs.nixlore.dev>
References: <255131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255131/commits/ad3a8c4b6c715548f5b97905ed8e562016b2db4a
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/beam.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
index 88d37e80dce3..c1e15c230116 100644
--- a/doc/languages-frameworks/beam.section.md
+++ b/doc/languages-frameworks/beam.section.md
@@ -60,7 +60,7 @@ let
   pkgs = import <nixpkgs> { config = {}; overlays = []; };
 in
 pkgs.mkShell {
-  packages = with pkgs.beamPackages; [ rebar3 erlang-ls ];
+  packages = [ pkgs.beamPackages.rebar3 ];
 }
 ```
 
