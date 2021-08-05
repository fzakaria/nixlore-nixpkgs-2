From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] small fixes
Date: Thu, 05 Aug 2021 20:21:46 +0000
Message-ID: <132819.patch.6b28e19c7dd6@nixpkgs.nixlore.dev>
In-Reply-To: <132819@nixpkgs.nixlore.dev>
References: <132819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132819/commits/6b28e19c7dd6b1d40e1eed5b19606967ba181774
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/fragments/find_library.patch | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/fragments/find_library.patch b/pkgs/applications/networking/p2p/fragments/find_library.patch
index 50d5d0a45463..82d4e6ca9a31 100644
--- a/pkgs/applications/networking/p2p/fragments/find_library.patch
+++ b/pkgs/applications/networking/p2p/fragments/find_library.patch
@@ -1,6 +1,6 @@
 --- a/meson.build	2020-09-14 20:27:52.539520481 +0200
 +++ b/meson.build	2020-09-14 20:27:59.023657234 +0200
-@@ -32,10 +32,10 @@
+@@ -32,11 +32,11 @@
  				meson.get_compiler('c').find_library('dht'),
  				meson.get_compiler('c').find_library('natpmp'),
  				meson.get_compiler('c').find_library('event'),
