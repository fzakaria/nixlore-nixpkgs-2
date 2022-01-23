From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stdenv: fix shellcheck complaining about things not being posix compliant
Date: Sun, 23 Jan 2022 02:51:28 +0000
Message-ID: <156252.patch.24880b690b31@nixpkgs.nixlore.dev>
In-Reply-To: <156252@nixpkgs.nixlore.dev>
References: <156252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156252/commits/24880b690b31d91a4c1dda3339a125d844ec5125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/stdenv/generic/setup.sh | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 563c07407ffa..0777fa830c10 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1,3 +1,4 @@
+# shellcheck shell=bash
 __nixpkgs_setup_set_original=$-
 set -eu
 set -o pipefail
