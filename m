From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: remove outdated alias throws
Date: Thu, 10 Feb 2022 20:29:22 +0000
Message-ID: <159031.patch.6b3f995bace3@nixpkgs.nixlore.dev>
In-Reply-To: <159031@nixpkgs.nixlore.dev>
References: <159031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159031/commits/6b3f995bace38383fe44c52a831433d74034f07c
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

third attempt:
- https://github.com/NixOS/nixpkgs/commit/c4156912399fcaaa21e0afb5def6acbd85194518
- https://github.com/NixOS/nixpkgs/commit/063680580c5950e855ffff39d1609c67313f0218
---
 pkgs/top-level/aliases.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 82cc419298bf..91d27030f638 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -413,7 +413,6 @@ mapAliases ({
   gnuradio-rds = gnuradio3_7.pkgs.rds; # Added 2019-05-27, changed 2020-10-16
   gnustep-make = gnustep.make; # Added 2016-7-6
   gnuvd = throw "gnuvd was removed because the backend service is missing"; # Added 2020-01-14
-  go_1_12 = throw "go_1_12 has been removed"; # Added 2020-04-26
   gobby5 = gobby; # Added 2021-02-01
   gobjectIntrospection = gobject-introspection; # Added 2018-12-02
   gogoclient = throw "gogoclient has been removed, because it was unmaintained"; # Added 2021-12-15
