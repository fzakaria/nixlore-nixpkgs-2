From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/27] nixos/setup-etc: Add shebang
Date: Fri, 08 Apr 2022 12:26:06 +0000
Message-ID: <167863.patch.adb8b167533f@nixpkgs.nixlore.dev>
In-Reply-To: <167863@nixpkgs.nixlore.dev>
References: <167863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167863/commits/adb8b167533fec3b3c692cc2acecbd032c41cea0
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/etc/setup-etc.pl | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/etc/setup-etc.pl b/nixos/modules/system/etc/setup-etc.pl
index ea0a38308172..9db657c8bd1b 100644
--- a/nixos/modules/system/etc/setup-etc.pl
+++ b/nixos/modules/system/etc/setup-etc.pl
@@ -1,3 +1,5 @@
+#! @perl@/bin/perl
+
 use strict;
 use File::Find;
 use File::Copy;
