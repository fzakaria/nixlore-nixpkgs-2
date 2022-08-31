From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.sphinxcontrib-openapi: link to upstream PR
Date: Wed, 31 Aug 2022 13:37:29 +0000
Message-ID: <189112.patch.59f363c74667@nixpkgs.nixlore.dev>
In-Reply-To: <189112@nixpkgs.nixlore.dev>
References: <189112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189112/commits/59f363c74667a4bfaa7833d3cc0efcdfa261ab67
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cilium sent a PR upstream at
https://github.com/sphinx-contrib/openapi/pull/127.

Link to it from here, so we know when to switch away from the fork.
---
 .../python-modules/sphinxcontrib-openapi/default.nix           | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix b/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
index fbdeb9ae00a3..b29c5b790349 100644
--- a/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
@@ -23,6 +23,9 @@ buildPythonPackage rec {
   # https://github.com/cilium/cilium/commit/b9862461568dd41d4dc8924711d4cc363907270b and
   # https://github.com/cilium/openapi/commit/cd829a05caebd90b31e325d4c9c2714b459d135f
   # for details.
+  # PR to switch upstream sphinx-contrib/openapi from m2r to sphinx-mdinclude:
+  # https://github.com/sphinx-contrib/openapi/pull/127
+  # (once merged, we should switch away from that fork again)
   src = fetchFromGitHub {
     owner = "cilium";
     repo = "openapi";
