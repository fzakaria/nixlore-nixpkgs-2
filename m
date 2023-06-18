From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poetry2nix overrides: readd ihatemoney
Date: Sun, 18 Jun 2023 10:06:15 +0000
Message-ID: <238391.patch.a88388be6734@nixpkgs.nixlore.dev>
In-Reply-To: <238391@nixpkgs.nixlore.dev>
References: <238391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238391/commits/a88388be67348c51e442f60c9733a559b2abbd37
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it was unduely removed in https://github.com/NixOS/nixpkgs/pull/225285

See https://github.com/NixOS/nixpkgs/pull/225285/files/3cc8b4477e175bb700022c147a59bd40e0de8161#diff-023a4624b5b2b252529285ae13a4827ca0343fc11a93630c0a6c87eb550b258a
---
 .../tools/poetry2nix/poetry2nix/overrides/build-systems.json   | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
index a823186c3790..52502fedb369 100644
--- a/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
+++ b/pkgs/development/tools/poetry2nix/poetry2nix/overrides/build-systems.json
@@ -7199,6 +7199,9 @@
   "igraph": [
     "setuptools"
   ],
+  "ihatemoney": [
+    "setuptools"
+  ],
   "ijson": [
     "setuptools"
   ],
