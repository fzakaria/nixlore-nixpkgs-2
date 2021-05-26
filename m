From: "Tobias Bergkvist" <tobias@bergkv.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/49] Remove line at the bottom of make-binary-wrapper that executes makeBinaryWrapper "$@"
Date: Wed, 26 May 2021 23:50:18 +0000
Message-ID: <124556.patch.1d6428140194@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556/commits/1d6428140194b5bac68266ca11a441ed6f63571c
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/make-binary-wrapper.sh | 2 --
 1 file changed, 2 deletions(-)
 mode change 100755 => 100644 pkgs/build-support/setup-hooks/make-binary-wrapper.sh

diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper.sh b/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
old mode 100755
new mode 100644
index b77aca60a01d..33310948333a
--- a/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-binary-wrapper.sh
@@ -104,5 +104,3 @@ escapeStringLiteral() {
     result=${result//$'\r'/"\r"}
     printf "%s" "$result"
 }
-
-makeBinaryWrapper "$@"
