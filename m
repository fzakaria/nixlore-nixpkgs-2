From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/22] nixos/manual: delete disabled xincludes
Date: Wed, 08 Feb 2023 15:18:03 +0000
Message-ID: <215324.patch.70983153422d@nixpkgs.nixlore.dev>
In-Reply-To: <215324@nixpkgs.nixlore.dev>
References: <215324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215324/commits/70983153422d53f303c0d94cb76dd565f056d0bf
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

userconfiguration.xml hasn't existed for a while, and this comment will
interfere with processing we'll be doing shortly.
---
 nixos/doc/manual/manual.xml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/doc/manual/manual.xml b/nixos/doc/manual/manual.xml
index d2ae3cb64c8a..4440f8e04baa 100644
--- a/nixos/doc/manual/manual.xml
+++ b/nixos/doc/manual/manual.xml
@@ -12,7 +12,6 @@
  <xi:include href="installation/installation.xml" />
  <xi:include href="configuration/configuration.xml" />
  <xi:include href="administration/running.xml" />
-<!-- <xi:include href="userconfiguration.xml" /> -->
  <xi:include href="development/development.xml" />
  <xi:include href="./from_md/contributing-to-this-manual.chapter.xml" />
  <appendix xml:id="ch-options">
