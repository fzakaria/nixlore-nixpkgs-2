From: =?utf-8?q?Lennart_M=C3=BChlenmeier?= <lennart@cope.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/doc/rl-2305: add highlight for Budgie DE
Date: Thu, 06 Apr 2023 22:22:21 +0000
Message-ID: <225061.patch.8518c86f67b1@nixpkgs.nixlore.dev>
In-Reply-To: <225061@nixpkgs.nixlore.dev>
References: <225061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225061/commits/8518c86f67b15220147746e863eeeb0120a431a2
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2305.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
index b4557312166e..bf3d92c26f6c 100644
--- a/nixos/doc/manual/release-notes/rl-2305.section.md
+++ b/nixos/doc/manual/release-notes/rl-2305.section.md
@@ -24,6 +24,8 @@ In addition to numerous new and upgraded packages, this release has the followin
 
 - `libxcrypt`, the library providing the `crypt(3)` password hashing function, is now built without support for algorithms not flagged [`strong`](https://github.com/besser82/libxcrypt/blob/v4.4.33/lib/hashes.conf#L48). This affects the availability of password hashing algorithms used for system login (`login(1)`, `passwd(1)`), but also Apache2 Basic-Auth, Samba, OpenLDAP, Dovecot, and [many other packages](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20libxcrypt&type=code).
 
+- Added the [Budgie Desktop](https://github.com/BuddiesOfBudgie/budgie-desktop) environment. It can be enabled through services.xserver.desktopManager.budgie.enable. Take a look at the [project's repository for screenshots](https://github.com/BuddiesOfBudgie/budgie-desktop/blob/fcd9d971239b6960bb48d4ad264bdffe0fd803f0/.github/screenshots/MainDesktop.jpg).
+
 ## New Services {#sec-release-23.05-new-services}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
