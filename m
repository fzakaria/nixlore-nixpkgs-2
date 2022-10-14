From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] erlangR22: mark with knownVulnerabilities CVE-2022-37026
Date: Fri, 14 Oct 2022 17:03:35 +0000
Message-ID: <196019.patch.c7c45d325f5d@nixpkgs.nixlore.dev>
In-Reply-To: <196019@nixpkgs.nixlore.dev>
References: <196019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196019/commits/c7c45d325f5d6ef72908d78ebd500a3cdb94dafe
X-GitHub-Login: pshirshov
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
