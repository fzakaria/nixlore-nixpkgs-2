From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] erlangR22: mark with knownVulnerabilities CVE-2022-37026
Date: Thu, 29 Sep 2022 19:14:54 +0000
Message-ID: <193566.patch.21a72508a65e@nixpkgs.nixlore.dev>
In-Reply-To: <193566@nixpkgs.nixlore.dev>
References: <193566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193566/commits/21a72508a65e9d64ae146b423ffb973c1597143e
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/R22.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/interpreters/erlang/R22.nix b/pkgs/development/interpreters/erlang/R22.nix
index 23c77300c03d..c42af71eacc8 100644
--- a/pkgs/development/interpreters/erlang/R22.nix
+++ b/pkgs/development/interpreters/erlang/R22.nix
@@ -3,4 +3,5 @@
 mkDerivation {
   version = "22.3.4.24";
   sha256 = "0c9713xa8sjw7nr55hysgcnbvj7gzbrpzdl94y1nqn7vw4ni8is3";
+  meta.knownVulnerabilities = [ "CVE-2022-37026" ];
 }
