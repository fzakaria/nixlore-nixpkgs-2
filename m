From: "Max Bachmann" <kontakt@maxbachmann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] remove outdated dependencies
Date: Sat, 03 Dec 2022 10:53:38 +0000
Message-ID: <204259.patch.ec33cc68557c@nixpkgs.nixlore.dev>
In-Reply-To: <204259@nixpkgs.nixlore.dev>
References: <204259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204259/commits/ec33cc68557c4ec21608139252aea64edaf148bf
X-GitHub-Login: maxbachmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rapidfuzz/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/rapidfuzz/default.nix b/pkgs/development/python-modules/rapidfuzz/default.nix
index 0bb9b1e78dc1..07b7f89b2e16 100644
--- a/pkgs/development/python-modules/rapidfuzz/default.nix
+++ b/pkgs/development/python-modules/rapidfuzz/default.nix
@@ -7,10 +7,8 @@
 , ninja
 , scikit-build
 , setuptools
-, jarowinkler
 , numpy
 , hypothesis
-, jarowinkler-cpp
 , pandas
 , pytestCheckHook
 , rapidfuzz-cpp
