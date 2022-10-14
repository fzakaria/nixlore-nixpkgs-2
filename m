From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] erlangR21: mark with knownVulnerabilities CVE-2022-37026
Date: Fri, 14 Oct 2022 17:03:34 +0000
Message-ID: <196019.patch.233729cdb419@nixpkgs.nixlore.dev>
In-Reply-To: <196019@nixpkgs.nixlore.dev>
References: <196019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196019/commits/233729cdb4198f9e2aa17acd46ddad8bd2479cc3
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2f600e3f8224c0f9650ad6ded79b0b2f54d57e6a)
---
 pkgs/development/interpreters/erlang/R21.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/erlang/R21.nix b/pkgs/development/interpreters/erlang/R21.nix
index 7706bd69fbf5..3af1198bdd54 100644
--- a/pkgs/development/interpreters/erlang/R21.nix
+++ b/pkgs/development/interpreters/erlang/R21.nix
@@ -3,4 +3,5 @@
 mkDerivation {
   version = "21.3.8.24";
   sha256 = "sha256-FNs+M4KFFKzfb4EG513HtyQ9eRRtxSPMpYq0bmRgY3g=";
+  meta.knownVulnerabilities = [ "CVE-2022-37026" ];
 }
