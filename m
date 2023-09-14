From: "Valentin Gagarin" <valentin.gagarin@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] make structured examples
Date: Thu, 14 Sep 2023 15:03:59 +0000
Message-ID: <255131.patch.0e5bd2131469@nixpkgs.nixlore.dev>
In-Reply-To: <255131@nixpkgs.nixlore.dev>
References: <255131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255131/commits/0e5bd2131469caeba20d41c8cd5150aca8b43363
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/beam.section.md | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
index c1e15c230116..268f0bb2953c 100644
--- a/doc/languages-frameworks/beam.section.md
+++ b/doc/languages-frameworks/beam.section.md
@@ -47,13 +47,16 @@ There is also a `buildMix` helper, whose behavior is closer to that of `buildErl
 BEAM builders are not registered at the top level, simply because they are not relevant to the vast majority of Nix users.
 To use any of those builders into your environment, refer to them by their attribute path under `beamPackages`, e.g. `beamPackages.rebar3`:
 
-Example: Ephemeral shell
+::: {.example #ex-beam-ephemeral-shell}
+# Ephemeral shell
 
 ```ShellSession
 $ nix-shell -p beamPackages.rebar3
 ```
+:::
 
-Example: Declarative shell
+::: {.example #ex-beam-declarative-shell}
+# Declarative shell
 
 ```nix
 let
@@ -63,6 +66,7 @@ pkgs.mkShell {
   packages = [ pkgs.beamPackages.rebar3 ];
 }
 ```
+:::
 
 ## Packaging BEAM Applications {#packaging-beam-applications}
 
