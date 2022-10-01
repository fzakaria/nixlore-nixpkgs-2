From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] erlangR21: mark with knownVulnerabilities CVE-2022-37026
Date: Sat, 01 Oct 2022 00:06:07 +0000
Message-ID: <193790.patch.8f2155291876@nixpkgs.nixlore.dev>
In-Reply-To: <193790@nixpkgs.nixlore.dev>
References: <193790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193790/commits/8f215529187638ae3f8e2212bea7328658d657d3
X-GitHub-Login: github-actions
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
