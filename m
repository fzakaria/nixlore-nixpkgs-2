From: "Terin Stock" <terinjokes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/firefox: correct manual generation
Date: Sat, 05 Dec 2020 07:55:19 +0000
Message-ID: <105955.patch.edfe388d1e04@nixpkgs.nixlore.dev>
In-Reply-To: <105955@nixpkgs.nixlore.dev>
References: <105955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105955/commits/edfe388d1e04da72348ce5cefb523122a68acbd9
X-GitHub-Login: terinjokes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Corrects the level of the "Troubleshooting" section, and adds an anchor
for Firefox.
---
 doc/builders/packages/firefox.section.md | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/doc/builders/packages/firefox.section.md b/doc/builders/packages/firefox.section.md
index 734b1839a3e6..28fa3f0dbd7c 100644
--- a/doc/builders/packages/firefox.section.md
+++ b/doc/builders/packages/firefox.section.md
@@ -1,4 +1,4 @@
-# Firefox
+# Firefox {#sec-firefox}
 
 ## Build wrapped Firefox with extensions and policies
 
@@ -44,6 +44,6 @@ To view available enterprise policies visit [enterprise policies](https://github
 or type into the Firefox url bar: `about:policies#documentation`.
 Nix installed addons do not have a valid signature, which is why signature verification is disabled. This does not compromise security because downloaded addons are checksumed and manual addons can't be installed.
 
-# Troubleshooting
+## Troubleshooting {#sec-firefox-troubleshooting}
 If addons do not appear installed although they have been defined in your nix configuration file reset the local addon state of your Firefox profile by clicking `help -> restart with addons disabled -> restart -> refresh firefox`. This can happen if you switch from manual addon mode to nix addon mode and then back to manual mode and then again to nix addon mode.
 
