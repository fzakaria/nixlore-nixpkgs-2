From: "Valentin Gagarin" <valentin@fricklerhandwerk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] clarify wording
Date: Thu, 14 Sep 2023 15:03:57 +0000
Message-ID: <255131.patch.dbd7cd10130e@nixpkgs.nixlore.dev>
In-Reply-To: <255131@nixpkgs.nixlore.dev>
References: <255131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255131/commits/dbd7cd10130e5f93eb6e49395aaeca08aae0c82a
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: asymmetric <lorenzo@mailbox.org>
---
 doc/languages-frameworks/beam.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/beam.section.md b/doc/languages-frameworks/beam.section.md
index a111a2c57ff1..88d37e80dce3 100644
--- a/doc/languages-frameworks/beam.section.md
+++ b/doc/languages-frameworks/beam.section.md
@@ -45,7 +45,7 @@ There is also a `buildMix` helper, whose behavior is closer to that of `buildErl
 ## How to Install BEAM Packages {#how-to-install-beam-packages}
 
 BEAM builders are not registered at the top level, simply because they are not relevant to the vast majority of Nix users.
-To use any of those builders into your environment, refer to them by their attribute path `beamPackages.rebar3`:
+To use any of those builders into your environment, refer to them by their attribute path under `beamPackages`, e.g. `beamPackages.rebar3`:
 
 Example: Ephemeral shell
 
