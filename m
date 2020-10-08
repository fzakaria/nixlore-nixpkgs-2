From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/doc: Plasma wayland changelog
Date: Thu, 08 Oct 2020 22:24:47 +0000
Message-ID: <100057.patch.8a48cfce7b92@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057/commits/8a48cfce7b920ec88ce3be11801c9517a2c02129
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2111.section.md | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
index 4c6c33901479..1b6f66d126ca 100644
--- a/nixos/doc/manual/release-notes/rl-2111.section.md
+++ b/nixos/doc/manual/release-notes/rl-2111.section.md
@@ -18,6 +18,9 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - Activation scripts can now opt int to be run when running `nixos-rebuild dry-activate` and detect the dry activation by reading `$NIXOS_ACTION`.
   This allows activation scripts to output what they would change if the activation was really run.
+
+- We can now finally use Plasma on Wayland.
+
   The users/modules activation script supports this and outputs some of is actions.
 
 - bash now defaults to major version 5.
@@ -338,6 +341,7 @@ In addition to numerous new and upgraded packages, this release has the followin
   configuration file. For details, see the [upstream changelog](https://github.com/DataDog/datadog-agent/blob/main/CHANGELOG.rst).
 
 - `opencv2` no longer includes the non-free libraries by default, and consequently `pfstools` no longer includes OpenCV support by default.  Both packages now support an `enableUnfree` option to re-enable this functionality.
+- `services.xserver.displayManager.defaultSession = "plasma5"` does not work anymore, instead use either `"plasma"` for the Plasma X11 session or `"plasmawayland"` for the Plasma Wayland sesison.
 
 ## Other Notable Changes {#sec-release-21.11-notable-changes}
 
