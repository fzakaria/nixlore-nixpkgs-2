From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] erlangR22: mark with knownVulnerabilities CVE-2022-37026
Date: Sat, 01 Oct 2022 00:06:08 +0000
Message-ID: <193790.patch.0035fa523fbc@nixpkgs.nixlore.dev>
In-Reply-To: <193790@nixpkgs.nixlore.dev>
References: <193790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193790/commits/0035fa523fbc9d496a095f88084a22e4e1c8b557
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 21a72508a65e9d64ae146b423ffb973c1597143e)
---
 pkgs/development/interpreters/erlang/R22.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/erlang/R22.nix b/pkgs/development/interpreters/erlang/R22.nix
index 968583543406..0c5618210196 100644
--- a/pkgs/development/interpreters/erlang/R22.nix
+++ b/pkgs/development/interpreters/erlang/R22.nix
@@ -5,4 +5,5 @@
 mkDerivation {
   version = "22.3.4.24";
   sha256 = "0c9713xa8sjw7nr55hysgcnbvj7gzbrpzdl94y1nqn7vw4ni8is3";
+  meta.knownVulnerabilities = [ "CVE-2022-37026" ];
 }
