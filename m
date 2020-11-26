From: "Wil Taylor" <cert@wiltaylor.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] Update doc/languages-frameworks/qt.section.md
Date: Thu, 26 Nov 2020 09:41:43 +0000
Message-ID: <105004.patch.5d51adecc19c@nixpkgs.nixlore.dev>
In-Reply-To: <105004@nixpkgs.nixlore.dev>
References: <105004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105004/commits/5d51adecc19c0929576d33928e8b0d62dd58f02c
X-GitHub-Login: wiltaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jan Tojnar <jtojnar@gmail.com>
---
 doc/languages-frameworks/qt.section.md | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/doc/languages-frameworks/qt.section.md b/doc/languages-frameworks/qt.section.md
index b2be4acfdf36..0cd7ae8b8f7b 100644
--- a/doc/languages-frameworks/qt.section.md
+++ b/doc/languages-frameworks/qt.section.md
@@ -5,7 +5,8 @@ This section describes the differences between Nix expressions for Qt libraries
 
 There are primarily two problems which the Qt infrastructure is designed to address: ensuring consistent versioning of all dependencies and finding dependencies at runtime.
 
-**Nix expression for a Qt package (default.nix)**
+
+## Nix expression for a Qt package (default.nix) {#qt-default-nix}
 
 ```nix
 { mkDerivation, lib, qtbase }: #1
