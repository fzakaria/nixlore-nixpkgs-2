From: "Max Hausch" <max.hausch@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/setup-etc: Add shebang
Date: Mon, 15 May 2023 16:18:52 +0000
Message-ID: <232063.patch.3b29edefd858@nixpkgs.nixlore.dev>
In-Reply-To: <232063@nixpkgs.nixlore.dev>
References: <232063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232063/commits/3b29edefd85864956dbc94173f183c044d79d368
X-GitHub-Login: Mic92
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
