From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefox-beta-bin-unwrapped: 103.0b1 -> 104.0b1
Date: Tue, 26 Jul 2022 02:18:22 +0000
Message-ID: <182906.patch.76600295ec20@nixpkgs.nixlore.dev>
In-Reply-To: <182906@nixpkgs.nixlore.dev>
References: <182906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182906/commits/76600295ec20c1b4cf61116cc6c2b334f2195a60
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/firefox-bin/beta_sources.nix     | 786 +++++++++---------
 1 file changed, 393 insertions(+), 393 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix
index 359cb7a04f74..90fa682a6168 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix
@@ -1,985 +1,985 @@
 {
-  version = "103.0b1";
+  version = "104.0b1";
   sources = [
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/ach/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/ach/firefox-104.0b1.tar.bz2";
       locale = "ach";
       arch = "linux-x86_64";
-      sha256 = "e77a9e8f2c453aabe5eafcb69f16fc418e0e08eb6bf02c3dffff46e4019a35d0";
+      sha256 = "8fe356ad09d2ee81b25127c00ccca6984e54262300cdebbac52d89a440966b9d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/af/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/af/firefox-104.0b1.tar.bz2";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "b1273dc0f12e5d46aa42ae650e4b8f5461ffcb8543ffbfa4aef87d2741609d3d";
+      sha256 = "17b33f89c9788e71dbe758799fa9f4113840d91fcd9db875ea9d0d15cea96eb9";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/an/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/an/firefox-104.0b1.tar.bz2";
       locale = "an";
       arch = "linux-x86_64";
-      sha256 = "ab66461db69b626f7d6d778547c2e599507c57d1a0dc4ea761c60af6c405f7c6";
+      sha256 = "73b87e220fd5f26716a96c50f8cfff266040b5318279b8291a64df87185ee5aa";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/ar/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/ar/firefox-104.0b1.tar.bz2";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "d99587f286f43f4039dc7d9a13861c6e2dc39c15fe04c851862adcda3f373d0d";
+      sha256 = "c591cb85178d6e4a43507d390667b9d6b4d84655414a9dbfd23249fd2190b8d8";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/ast/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/ast/firefox-104.0b1.tar.bz2";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "be49c5669836a99888ca521690698b28c92d18888e1b6046d552084349a568ac";
+      sha256 = "f2889ae8e9fba52ed2213ee0858d42d29d9659ff9dda29d86fbc5994c6c6eba6";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/az/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/az/firefox-104.0b1.tar.bz2";
       locale = "az";
       arch = "linux-x86_64";
-      sha256 = "25b7dab82b0bad14eb364ecb7b68efca804b7b7bd242ab0a5e6cc08ec9a80417";
+      sha256 = "ea24657721c2ded4ce5010299bd84ad396ec9b8322e57bca9bef9f7de0df4f9e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/be/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/be/firefox-104.0b1.tar.bz2";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "4a8e468f84bfb025a705d2ad043c372862c460b72eca9b3f920c7dfa1986a9c7";
+      sha256 = "179258cf9970f80d95403d349035027c533fdea839fc23bfef8a4c82e0ed1d41";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/bg/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/bg/firefox-104.0b1.tar.bz2";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "aaa8b8e0aeb6b1ec782c4f669596a5b87bff12cd5532f40738fa09975c0bd037";
+      sha256 = "b634f90612adb6ac369e9f6e7eaf3d6e497719e13f3b7fe5e7cf1af76fa96ce7";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/bn/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/bn/firefox-104.0b1.tar.bz2";
       locale = "bn";
       arch = "linux-x86_64";
-      sha256 = "cdccd7d9a1f02d898b1b2b649b0c9a1f75ddc016210d286631b7b12481d1f4ab";
+      sha256 = "e2b421951f22fc9592a6aea5b2289559e4941a3bb8b3d7a8c0b3a414c8f18465";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/br/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/br/firefox-104.0b1.tar.bz2";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "f766df7fcd289325236c941cdcbb21d59e058f2a6c294e89e4f91cd124a5b6ed";
+      sha256 = "87d8764f0a7c3a8cb20d5603dfcdb5376433dac0ec72188c237e93f14aa3bc95";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/bs/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/bs/firefox-104.0b1.tar.bz2";
       locale = "bs";
       arch = "linux-x86_64";
-      sha256 = "419fac4169d387234290ddb8583da7d9508b0a543be57812536febc51ca2c95e";
+      sha256 = "c01ed8dd20bae5602ff0e66dfff680693af0f88694ee40aea0dbe2317b9cf5b6";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/ca-valencia/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/ca-valencia/firefox-104.0b1.tar.bz2";
       locale = "ca-valencia";
       arch = "linux-x86_64";
-      sha256 = "29117e310e5e3f3ea3c267742c9e4a438d7168448a47567a6273941ee500ac5e";
+      sha256 = "9b750f4685efdb9aba9c362e06fc17beeef82ee91a46b6edbab019b085d14319";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/ca/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/ca/firefox-104.0b1.tar.bz2";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "3338089808f6de7d166f722e09f6b562f97708d7df120f8ba6c8ae6fb7cee614";
+      sha256 = "6f0bb843aad67768d582ef902c157f2a5766654d17e61e98a81e578821a5d8ed";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/cak/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/cak/firefox-104.0b1.tar.bz2";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "cb792f61a246b3bd813313adf9dcd241e28fc93dc69fdc7abf8d9aa73e06dcb8";
+      sha256 = "14e5f0be80068cae529f93088147a20a13c399476dc406c2fa22bab88367c912";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/cs/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/cs/firefox-104.0b1.tar.bz2";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "5d03e109baa44643df715a334ccee6ebdb755518e93c2af8ccfb8be8406f9d28";
+      sha256 = "e8140872faff7544cda98620a9ea224f80666ba8cdb8bee1ebe7da859c866a40";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/cy/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/cy/firefox-104.0b1.tar.bz2";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "b0075b2963cd81fa9939db6c16d76f7122484aeba2a3bf9c8a157f4aaac7233f";
+      sha256 = "d09073d104cfe43968b49898042621d5a01e8d01722eb8505ce86faa3e8f609e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/da/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/da/firefox-104.0b1.tar.bz2";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "ed214e9b1214aa35434d4f0a0beeac69a557343d2bf1ecf93745351921af7ce1";
+      sha256 = "a544a66519f218a172cd852ee8dc48e5223a16fb50fc336379f3261006294c6d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/de/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/de/firefox-104.0b1.tar.bz2";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "09b2272df4a257d5b08ae6daa7bbe03004cc9e0382ac55fd56b42ebbe4dff2d8";
+      sha256 = "64a4dd3787adee4a23864601c5d8e74f75ed549659d7c4dceca423ffb5c2570d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/dsb/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/dsb/firefox-104.0b1.tar.bz2";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "f734143615eb7ca0df752e4eacdfe95e57486a1e91b983ea4a984a743fe298c8";
+      sha256 = "c0f4d6dc8611a7d46a49dc4d3d7031236697f5f6fad1acf35287c819de5f7af1";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/el/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/el/firefox-104.0b1.tar.bz2";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "070d941045f5653ab4cad25efa14426884b89109e06866695b5f63a22c034e6a";
+      sha256 = "7b9732e9ffbd2f6ba4d4128534f441fe9f2e45d5c88014417fd4cc048d082f9b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/en-CA/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/en-CA/firefox-104.0b1.tar.bz2";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "fca95b1394c39750445ef300ce217dfc917dcd11afc2747a35a7e814ec97e946";
+      sha256 = "b9ec75df5d20cf395d747ea6e1c5f542c840b3fa17bd77eea8a086bfdc9220f7";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/en-GB/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/en-GB/firefox-104.0b1.tar.bz2";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "ee28b02b41cd20c2c3cbd62b347f01a6f5800a2ac4fe34bca62e760c8d01f085";
+      sha256 = "42b4a3820f8fd60f225cd3ffb50a8fc65f4442651a8015ce494da59606686f1c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/en-US/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/en-US/firefox-104.0b1.tar.bz2";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "8e55da62928362936b41558d05ff5227d6f74377837d90f39ac996ad5de9dcda";
+      sha256 = "654cb62c05d5a11ef3165b80b79ea8ac003d4d9511904f717a3fae2a1ba19cf8";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/eo/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/eo/firefox-104.0b1.tar.bz2";
       locale = "eo";
       arch = "linux-x86_64";
-      sha256 = "fd52f925cdfea62e1e78b6b7a62b3c4719ffbeaa4a3c2bbe54d03831f0b6faf4";
+      sha256 = "4a1e0728ddbc695270eac37c91f7466303cccd7dba1a5f287c9d90b6bea606bb";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/es-AR/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/es-AR/firefox-104.0b1.tar.bz2";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "eeb01f53e74e08122e1856ef22faadb9b0b0c6cad19e17ea30be4245dfa936a9";
+      sha256 = "07db50f3af6594108c96030f287f8b444ac73b8a6f1c0531a70e607a2fd293e3";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/es-CL/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/es-CL/firefox-104.0b1.tar.bz2";
       locale = "es-CL";
       arch = "linux-x86_64";
-      sha256 = "256428f2325318019581f2c7a48d354b791ca4a8633f8169f5f73e89f4e2e593";
+      sha256 = "e33984c967a67ec50acea543544e1c997a826d04b8f8f4e62a46bd23fab2df03";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/es-ES/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/es-ES/firefox-104.0b1.tar.bz2";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "0f09f6eef91f977e4bc04c0b408a5e1e8821dcb341595fe4060de6d71bffb8cf";
+      sha256 = "7d77541eaff4557b8e735d5e10b96cbbf728576d21ce52ef29a949a848c2c09c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/es-MX/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/es-MX/firefox-104.0b1.tar.bz2";
       locale = "es-MX";
       arch = "linux-x86_64";
-      sha256 = "478ed82b6741d4041bbd68bec6bc728032c4ba46e747e90600b15281f29530fb";
+      sha256 = "3a0276ad270b572e7b8fea2111968e851251b01ec64efa9abaf692af8c7411ee";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/et/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/et/firefox-104.0b1.tar.bz2";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "17d9ffd5c4d27e3b4e325ee3765e2958d2982f7e550a42dbb6d0904ddcaca334";
+      sha256 = "bfc1d64cfb2ada28e17a3dec60d635b2fb3108398a26a97c9548df24027cf950";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/eu/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/eu/firefox-104.0b1.tar.bz2";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "8b57f673a82bf2352766dfbd93bb3f2ae1e03d3efd8e03738dfaa9151b18d9a2";
+      sha256 = "602cfd6cd08b7c01f2b7f9ae8df23a35cd01322f9647e04015e17950b1b67e25";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/fa/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/fa/firefox-104.0b1.tar.bz2";
       locale = "fa";
       arch = "linux-x86_64";
-      sha256 = "720a1a69b1c3bb489abe3a40d32d8c058607378ddbd787e675f1eb6224c6ee45";
+      sha256 = "df676c89e4471d948c93638c4ebce742c58fac24292eb7cc97b7f3ef3773b025";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/ff/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/ff/firefox-104.0b1.tar.bz2";
       locale = "ff";
       arch = "linux-x86_64";
-      sha256 = "5782d5f3d85f4933e2fb22744067c80ebd2f7d9dc5bdd4725a88605769424bc5";
+      sha256 = "8c694759a808a1060898091a5ec4fb4f3a198580f72c631032bc1840b2cc48f4";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/fi/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/fi/firefox-104.0b1.tar.bz2";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "7243d19edaca07f207f506c9e5822462636948e9c98a09516a6f1a06aa2fde17";
+      sha256 = "ed0c923381fa7d607d0cee97f334f1f480aef155519d38a865c44bc4bce3084d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/fr/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/fr/firefox-104.0b1.tar.bz2";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "3c31e407c9994dd41b408972a97b8f6802adbb8f4e4de2fe5681f12b1c2ba46e";
+      sha256 = "a89a65b5b0d03635a3995a4a23a557d627467072217e81743164251d921204f1";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/fy-NL/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/fy-NL/firefox-104.0b1.tar.bz2";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "1845400c14c5acd9d1beecc9bc7a9f3ca78ce79d5955de1f97d2bb2f7553f552";
+      sha256 = "9edccaaae3e728ecbd461ffb793a45df30bc8aa0e88e0bd1d1a9d5d12e999e4c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/ga-IE/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/ga-IE/firefox-104.0b1.tar.bz2";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "0cc338cb641359f95c46abfb8797076cd18948ce60201f5d5c2ad6458f0827a1";
+      sha256 = "0edda26199e2ac9159cdfdcc6404d632d0957013eb67d51098ba765dfc7c4e30";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/gd/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/gd/firefox-104.0b1.tar.bz2";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "c3a62def48c5d2fe94aad3667dcfb53e3dc4359a35704fe03126d02129605585";
+      sha256 = "c82b63b6fdb6773061f9925738988cacb737b60b1aeceac57d61210de58e2c68";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/gl/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/gl/firefox-104.0b1.tar.bz2";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "e6d75519a4ad92e2a47df7d128e5d274c3f9af616da0952e6079c25dd0ec0d11";
+      sha256 = "2e5209a34d5692bd50991bf752bcb6d6a87feedee5e1aa26b1eb641a301ad1b8";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/gn/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/gn/firefox-104.0b1.tar.bz2";
       locale = "gn";
       arch = "linux-x86_64";
-      sha256 = "1b139385e6ad84170caa3b9436115bfb654a8e3039cf7a22f79ed820c12fe229";
+      sha256 = "88330362db61c88f13d1e7a0fe8917b7b6183fe6f6b97eeeb6a144b8ff122d76";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/gu-IN/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/gu-IN/firefox-104.0b1.tar.bz2";
       locale = "gu-IN";
       arch = "linux-x86_64";
-      sha256 = "56ffb80ef64b22b26e030cac584040de6d0c99b7065fe149d7c34c6a0896b357";
+      sha256 = "6bba4a8e75ddaeaf3075759a9bdb7be4909b03fc16b57366520dba9b361db0b2";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/he/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/he/firefox-104.0b1.tar.bz2";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "64787bb60b18c61b7c6c7cc518a81094338b7274a75356656deb5f4be6e08dc5";
+      sha256 = "ac0dde5e64f9609361d35e60fe29e26087efac8f3b2ba59f2872252b65c7f677";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/hi-IN/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/hi-IN/firefox-104.0b1.tar.bz2";
       locale = "hi-IN";
       arch = "linux-x86_64";
-      sha256 = "98e8cfaebfaa36a856b6f360b61e24d57201bf79822c3d62e6a64d30ed2e899a";
+      sha256 = "89d11b1a65abc503b573c976c327b231077bdb8d3cb89b727ca6f72b087c6f7c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/hr/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/hr/firefox-104.0b1.tar.bz2";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "340f188ed896d4882c0fa3134273329b19c5373f9395888a84058051af603274";
+      sha256 = "a46d7cd96e2252c9157535b4337fb8b6a3559629ac8c9ccee7f465a19cf95d62";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/hsb/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/hsb/firefox-104.0b1.tar.bz2";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "d361d008a24cc36b4d48e1c8f058806c4c491477afc2057b2fb77dc8da606f7a";
+      sha256 = "f7a0f1ea9bd56577bbbb13d0f2eebe42e3ed4e249f3834170bab944df42a548d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/hu/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/hu/firefox-104.0b1.tar.bz2";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "bc0759ae5233294c6375c3d5bf8b11e931a695ace115a22ca0432793770d0025";
+      sha256 = "63e147ae2ca968eb7f3781e89a5f36e19354363699c832e13253594bf534d1cb";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/hy-AM/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/hy-AM/firefox-104.0b1.tar.bz2";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "9116b1fc7017f228eff30fb092cd16eae1fbe2baf76b818fd9e3a7c7c26e03e1";
+      sha256 = "4df983ca74f7e3768848040361ddebeabc10334426b439f40bf825a442bcdfeb";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/ia/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/ia/firefox-104.0b1.tar.bz2";
       locale = "ia";
       arch = "linux-x86_64";
-      sha256 = "8ae6b04d148511a208384e465d249eabae03f622c86eb2f08f24bc52fe91301f";
+      sha256 = "6cb24d449d906e7ae50ae957c13092a14740ad9c549b3c47a39a9713ac4ba6d2";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/id/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/id/firefox-104.0b1.tar.bz2";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "9ea923557bd391e27f7e5c54fdce8af9fa71ca42e4c07d548eb92b5e3a7415ce";
+      sha256 = "6b3f491f9670bd2a0fef56573fb3b2ad8932cc973acd96e342a0c311a77e34b1";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/is/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/is/firefox-104.0b1.tar.bz2";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "6c47459047153785d670dbae32fd4afee7981a5647c49d599291389eaf79596d";
+      sha256 = "e67435961617cdb9a468ae4c197a456453a98dbbcf140f8df5e7cfa548302058";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/it/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/it/firefox-104.0b1.tar.bz2";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "e1a52d39c537b3e89b73b0af3af16775bb19afe01b3410a7f7a5b55e5fb0cd98";
+      sha256 = "5ea14a0be93c6bf379e3c2defa8f124a8f68cc5643c96706ed5d0da85adc3368";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/ja/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/ja/firefox-104.0b1.tar.bz2";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "4c41f76e40af37a5b40b2f031525d5ba2b69939df7a1321e2a352d295d8be4c7";
+      sha256 = "b9f785fcd5f71682f1c208b7341563462603a98599f774a503a23b2169e6bf92";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/ka/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/ka/firefox-104.0b1.tar.bz2";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "b3035af506708003f54e6d27cbd51f075b01a653748b7319e04c423216d15b2b";
+      sha256 = "0024773397dce09adf194fa76e63899f01d4b750ac286de5501c09664b238890";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/kab/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/kab/firefox-104.0b1.tar.bz2";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "0b76202209c739097f599d44a4ed5fbdee126df100541cc38fa1a606f5de9479";
+      sha256 = "4eb2db4ea8b92a431e6ea0f0662036b216a88def552a296be0193587d0512185";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/kk/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/kk/firefox-104.0b1.tar.bz2";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "1416cc7e90ff329ccb2d3f622ed573f75bca07155a3191433486e84f6704c0bd";
+      sha256 = "d04f186b28c4d27548a77f2b2203a2c264da4ab846a39a1e30118bffb6c41da7";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/km/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/km/firefox-104.0b1.tar.bz2";
       locale = "km";
       arch = "linux-x86_64";
-      sha256 = "7bc4caa3e146851ee4a00ee8c1b60a03dca9ee773a7f215d6f8f5c7f74d52f01";
+      sha256 = "e591cfc9c47af2e4b6b29d899ecdb8d1470775c0728ffc29a8283c5fcc089cac";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/kn/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/kn/firefox-104.0b1.tar.bz2";
       locale = "kn";
       arch = "linux-x86_64";
-      sha256 = "e08cd9ee7e09540b5c40b1c6cf5a9c62a5a7d7c0bd39f9eaa5086b45297bdeb4";
+      sha256 = "3ff7119bca59295b0ef1b713844d2e4334219510af3183a7bf832dccf6c88b93";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/ko/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/ko/firefox-104.0b1.tar.bz2";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "de0329820c4cbf3bdda481021ff707c284c1a0aba86b174ddcf3586bf62b43bf";
+      sha256 = "6f686b98aa26e2948c3d3ea5b473bd35a0fdbdefd0f955e5868ab386727fcba9";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/lij/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/lij/firefox-104.0b1.tar.bz2";
       locale = "lij";
       arch = "linux-x86_64";
-      sha256 = "829180ab380ce54a58487a483455e8f039c2e8be35b2a97e92b80061d886c573";
+      sha256 = "46131153e2fc368f4de15ce3c310e957be5b91c780685673d78a2e6794372af1";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/lt/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/lt/firefox-104.0b1.tar.bz2";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "ae16e359869f259a408e7b16a2560099aa1211f193e7e28bf844e4554a37885b";
+      sha256 = "87e23b4015899f1fe16a28d6c416894d6e01b11b69601620a8321aa8eaf69d7e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/lv/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/lv/firefox-104.0b1.tar.bz2";
       locale = "lv";
       arch = "linux-x86_64";
-      sha256 = "3e948c5655c7bfcd04aa1f35c1f7dd867b9808702dfd325444bd16f35781108d";
+      sha256 = "4842c1271a43a79292670815dc65c86b572f4e007f4a401b31ba485c25668ae3";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/mk/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/mk/firefox-104.0b1.tar.bz2";
       locale = "mk";
       arch = "linux-x86_64";
-      sha256 = "8bf9f7307ac0df062a6db8154cca6eed95a21c76008c113f52ed0c3936d11bc9";
+      sha256 = "bb873efa3c635f64223f52289651d432acaa43c8e3ff314c7b9c39e1445c9e5e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/mr/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/mr/firefox-104.0b1.tar.bz2";
       locale = "mr";
       arch = "linux-x86_64";
-      sha256 = "b5d31b6181acaaf918fda14a80a94f416564307866f7c43910e7e7cd01537e7b";
+      sha256 = "3c5df068829e98007a5918908ba70fa41828add36c5b40ec4e4fe809f985ca4f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/ms/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/ms/firefox-104.0b1.tar.bz2";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "f53b62682e3463a92d71c998925993b56bf8b91f4d08e5e824c3ec790dfd87bb";
+      sha256 = "76812a645ac11c3b2ad5ed6d3ca1ebf87a399b226bf72238254de0f66aba682a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/my/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/my/firefox-104.0b1.tar.bz2";
       locale = "my";
       arch = "linux-x86_64";
-      sha256 = "d55790d388b851b5ec7ffc4e6fe5f4fdefe3c17a11e963e139c989839c0e64b7";
+      sha256 = "e62425634850b8bc8174e8447750cf923924a1fc880246679bc15a3a5aec430f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/nb-NO/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/nb-NO/firefox-104.0b1.tar.bz2";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "5aa4e57459e5ba0b2259921dcc41af4eb99d7cf7e9fda1f02b16876a2bef638e";
+      sha256 = "ab3907087cfd567cc0dda27d868d457814b832fcf30e43e3a7e992eb99a6880b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/ne-NP/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/ne-NP/firefox-104.0b1.tar.bz2";
       locale = "ne-NP";
       arch = "linux-x86_64";
-      sha256 = "083953a5a1b6d4f826ced2948454336ec9a9140e73b215cdc562f1112227bb3d";
+      sha256 = "b02a34de07c46f804923aebf65ae98ed5294392d425234c4fdcc86723a3b8920";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/nl/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/nl/firefox-104.0b1.tar.bz2";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "3efb5fc44d569d57495813aa0fe6663de612ac7cc416f70c10399069939e52c3";
+      sha256 = "1150674ca23760bc770335d9373af51d4657159c7be8db6dd919b1c203e5188f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/nn-NO/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/nn-NO/firefox-104.0b1.tar.bz2";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "e4f889f1e90243feb70f46b84669ed8fbe82d62a762fbe4cbd85f3ccdf42c6d2";
+      sha256 = "a1a07abc529d4302171db4a1db352b23e5e9ca264cb9d8a5c74da4b520454a4a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/oc/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/oc/firefox-104.0b1.tar.bz2";
       locale = "oc";
       arch = "linux-x86_64";
-      sha256 = "290710214b2ec4a035a38c1cec7243c37f799268af6c816768c2a37fc63b776b";
+      sha256 = "dd77a877027bb06aca5f423e2cbd56a4a57bdff5ab96ee66e3c579eaf61d117c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/pa-IN/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/pa-IN/firefox-104.0b1.tar.bz2";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "ab44066353a49a9e61d176971724a51af052d3767c004c5828968ef9a415f455";
+      sha256 = "b56649ac0000fa0ffc14d9a2f58a2a649d6ac6ec2ebcf23b7ce3fa20f8f5790c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/pl/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/pl/firefox-104.0b1.tar.bz2";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "a9bd31e06881488e499c9542970e845978f41e9ad5706da9e2adc009af1fe67f";
+      sha256 = "74e39ef8efd669c7d1a8329e02edea60d4f7b811a7fe7f1e9fb4f2fe30124f14";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/pt-BR/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/pt-BR/firefox-104.0b1.tar.bz2";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "383f5fde0391f5e56353ceac7219e7ffdfd21a641baa8b21683557b831488753";
+      sha256 = "5211313540237ca9d3c69bb778eabec6478a2aea38bf7d090eca7e9b2e104ad2";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/pt-PT/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/pt-PT/firefox-104.0b1.tar.bz2";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "90beddf13673170df6d14aa77c7702a82da29bcc82537e89d6e3e16596215638";
+      sha256 = "5f61fc8951baff9a3ce342e4e87064028fac327d1ff19e7da4d5e47d398e50f2";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/rm/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/rm/firefox-104.0b1.tar.bz2";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "3d36530b58eb35272b97dc6a67e3f6c1f0458cb1d4c76d1676c16236709a74cf";
+      sha256 = "7ec68fb411b2ce60b3611551bea155827b3b6608193e3552a6a1d873929c5621";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/ro/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/ro/firefox-104.0b1.tar.bz2";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "13cf8256282893898ab73aea04dd5b4732b1b47e8394a3e68f402b9452b27145";
+      sha256 = "7bc8c1933d0d90e47f67bb1150cd235bdcc21b36e5927a83007857f0e29944a8";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/ru/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/ru/firefox-104.0b1.tar.bz2";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "2297dd1633ac06a0ade8d3595efcd5779ea98707a10fe0a155221ba23c3b00f0";
+      sha256 = "770524ae4a0b4b97c5f3b2a38891f12b52042ec9da367d74a9f9d7b305da3de9";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/sco/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/sco/firefox-104.0b1.tar.bz2";
       locale = "sco";
       arch = "linux-x86_64";
-      sha256 = "5aaaac20242b3c34c3464034f5e8485750e6b1bed1b22d25a403473a2dc6d4bd";
+      sha256 = "a7a5496971f9a39ed788787f2eefc2bc9f3190e1f45d87eac22d62c418c0ce98";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/si/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/si/firefox-104.0b1.tar.bz2";
       locale = "si";
       arch = "linux-x86_64";
-      sha256 = "8d5208e40281f858fc584da9bdf5d1135641f8269056beea81e71ac282acd5ed";
+      sha256 = "2d1898e289fb29349f06d70111eb45dfecf8d52d3e6773c64e0ba8f1f1fe8d85";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/sk/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/sk/firefox-104.0b1.tar.bz2";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "0402dd90ae9714b102f138d7404d44937a3605ab03ad63e3b8d499c8a06a3b40";
+      sha256 = "b01ac730870b5edf8dc36fbef8be5d4f1d9f20f4f7a0e914297a625f5374e049";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/sl/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/sl/firefox-104.0b1.tar.bz2";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "18c8876002cb846f4b0164c27c1b42435f97a72244cd057376a21d8300ffa20f";
+      sha256 = "ffba9fad876d0aadbb885473db47984485dacfd18165e3c3b66a8df81f3d83fa";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/son/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/son/firefox-104.0b1.tar.bz2";
       locale = "son";
       arch = "linux-x86_64";
-      sha256 = "504406b71c9c0253bbf298a1def95b0176041cbc6a6b305b14c19c08d84a7d51";
+      sha256 = "0236ef101e1bd2394198b9b5476843f388428060fb4b2a54a03d2c95521d9b9b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/sq/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/sq/firefox-104.0b1.tar.bz2";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "645a3d85f7af3ac5da80f19ddfad5e1c8c0d400bdf1a997f500dccd81b9ce422";
+      sha256 = "2abcaff398b65970e16a75b730d7d93596659eac4c25d334a5354079d6fe6fbf";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/sr/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/sr/firefox-104.0b1.tar.bz2";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "780fa6f8af6d61ee8a9de40e4ab015c8ba97cf3d4c421a9d6899485669b8337a";
+      sha256 = "75ab520945a3ad94f2bad9929107fe3066599072a36a31e087ba277db91c9382";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/sv-SE/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/sv-SE/firefox-104.0b1.tar.bz2";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "7b5ac62bbb2907209855522864de82bd19a866f46c2f4344b59cdcb34a3a18a2";
+      sha256 = "5a07e5c9ef3fce53d3730e6ad02f93eb079377546d32d3d2afc2016eae469ff4";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/szl/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/szl/firefox-104.0b1.tar.bz2";
       locale = "szl";
       arch = "linux-x86_64";
-      sha256 = "6fcf2c478d4298a35b4c7de975ddb408aec34b1660f1ef66b28f42ef8eb3d900";
+      sha256 = "c876d8d5b320300deffd9a772dae789175aff9e266058d9831ee79b49d992e7f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/ta/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/ta/firefox-104.0b1.tar.bz2";
       locale = "ta";
       arch = "linux-x86_64";
-      sha256 = "17a318e98c3663dec7c6ba34ccd56235b6bf1af34ad9d86e2d304125638cf445";
+      sha256 = "4b145b608086ae51520dc5e42286de28f2c0c8363ef577f3647ea7d5a44087e1";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/te/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/te/firefox-104.0b1.tar.bz2";
       locale = "te";
       arch = "linux-x86_64";
-      sha256 = "6d92dfedfbb792e96a61d2c4a5aa91cd32d3749dfff9b71db5e66ee2c6ba89d4";
+      sha256 = "303000b13b6c67de2ce8bc0123000a08f2a00e9e171fb446b3ae469c6cdfd920";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/th/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/th/firefox-104.0b1.tar.bz2";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "c97f2d8d900f056aa6151c50015ae636756cc6a9c72503e96b43809846fca995";
+      sha256 = "53089b660ca2f4a76b21ad9661d65e8a29d3e21f182863005609c166fb2c5748";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/tl/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/tl/firefox-104.0b1.tar.bz2";
       locale = "tl";
       arch = "linux-x86_64";
-      sha256 = "791907fd6e9643bafce953aa36b65e534263217a0456537455dd858e7bd81826";
+      sha256 = "12372406991a4e0c22f5db137c744be916251ce59df48e1f1128673559ae2046";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/tr/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/tr/firefox-104.0b1.tar.bz2";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "989ca055fe5a5163e2c889f6987bf9e8c9de1ca8bebeef28eb9ac7fa0638c602";
+      sha256 = "0038e5d5e99b079a73e0756efbac1a05f3f033dbb9d76a98f7b45ebd9d269e57";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/trs/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/trs/firefox-104.0b1.tar.bz2";
       locale = "trs";
       arch = "linux-x86_64";
-      sha256 = "eeeffcdfac3d7bf238c2b8538a342ada8103f4aae7b66b031ed22da51835791e";
+      sha256 = "7022e2ff905700c0483db04554794024f291a988ae2c0ef4a809190ac474ce3b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/uk/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/uk/firefox-104.0b1.tar.bz2";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "024623b898f922a60b383ae4c7b775f6c71cc8fa2e9038da27d6203ac8f78590";
+      sha256 = "3f2985f7bba8c584c2704c954b4452b7a6346caad7695633219e3fca2d83cd42";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/ur/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/ur/firefox-104.0b1.tar.bz2";
       locale = "ur";
       arch = "linux-x86_64";
-      sha256 = "18bcf9b742575350c67e1c1a8470b7c189fbbcea31a70207d8f5023ccfff30b0";
+      sha256 = "e45ccdf915a26eb3be86f1b6b7ca73dbe8be184b06ea2869f3fc438a351b10e7";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/uz/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/uz/firefox-104.0b1.tar.bz2";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "9c6c6b49e7ce518c760de7b8a536137de3668b2f1ca34024f5c463e5042d21c3";
+      sha256 = "ddd5e76340c38996595073cdb319bdd334c641ca6bc2d11d3cecc7fb244b341d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/vi/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/vi/firefox-104.0b1.tar.bz2";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "8d05c13db289e1ee4d748c4c0293e918415aa05fba76e808d6b480da3e11cdbb";
+      sha256 = "dad7985c23149f7a238bc497a2c39a7cdd33ffc28dd5b38767f5eb86c164f3ab";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/xh/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/xh/firefox-104.0b1.tar.bz2";
       locale = "xh";
       arch = "linux-x86_64";
-      sha256 = "b7ca9ad49455d5faef7b7fa9651bc996dda335feacc5f8e23865293282321bad";
+      sha256 = "6fa25ee6419f9aabc38901a04cbbc1b7a0a261818718a1b1a3490ad0ce24c57f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/zh-CN/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/zh-CN/firefox-104.0b1.tar.bz2";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "5dd7957a3db1f270e6a1af7b50c839c0e53903ec4ab06e655d36126e081f629f";
+      sha256 = "3a4fe873249b6f6893a81243dec91d9036d708d670bd56ba3b1688d9dbed0f2e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-x86_64/zh-TW/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-x86_64/zh-TW/firefox-104.0b1.tar.bz2";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "22ca39109e23b1611d9e5316991493bb6ef11a6420384af910aef7e1ff4392f0";
+      sha256 = "01724ea4c219d49bd5be82adad4fffce79316dd90a4842847b35f81812449496";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/ach/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/ach/firefox-104.0b1.tar.bz2";
       locale = "ach";
       arch = "linux-i686";
-      sha256 = "e1b8846cb18959478a53b84bc158455e761c9da6ed51c2e1f5843bffd7ff5316";
+      sha256 = "fd61dbda656dca0b204d43c69b1ca4cba39785a16a2b8ed923b3166fb0107889";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/af/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/af/firefox-104.0b1.tar.bz2";
       locale = "af";
       arch = "linux-i686";
-      sha256 = "28bd2be83943ec645f23a728580c82b94b77cd2a6094a5684a336a4ff5363545";
+      sha256 = "1c33a29bf211d8b2c33ea33573a19d3614636e7bdd45eeca06cafe4c856ba673";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/an/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/an/firefox-104.0b1.tar.bz2";
       locale = "an";
       arch = "linux-i686";
-      sha256 = "801fbbea772a6abaa7d8bc30f0d2ed831a68022c42a0f4108f17f18866221670";
+      sha256 = "323e2beb453466969f0e26d08664e806ee25eefba77972dadaa1d651defd221a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/ar/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/ar/firefox-104.0b1.tar.bz2";
       locale = "ar";
       arch = "linux-i686";
-      sha256 = "decd2c2b3872a479b6fc45992aa6f5050e102eee0385229eb1d5172042db0469";
+      sha256 = "b3c69307a79c0afab3b089904a9b7c45ae0b09e0832822c5a898756f63fb7392";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/ast/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/ast/firefox-104.0b1.tar.bz2";
       locale = "ast";
       arch = "linux-i686";
-      sha256 = "c140e8f7bf692dc5317dac8fca490b73cf12a5c0cc99375ea0cdc0c6cfd45c51";
+      sha256 = "e1b5e6f4ba5d0017c79198a14cd91ea6fe4ec00ff86695464ed856248ecc3e01";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/az/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/az/firefox-104.0b1.tar.bz2";
       locale = "az";
       arch = "linux-i686";
-      sha256 = "15a92b3c1e5215fed1c94a1d7c9e730519db258f48fdb552d2fef036b3d4f734";
+      sha256 = "dffb4466e50d850f1bd50246953f43afdc25a5473886f78dac216bafdc617cc4";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/be/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/be/firefox-104.0b1.tar.bz2";
       locale = "be";
       arch = "linux-i686";
-      sha256 = "78c9b3bcc76ef85f438836e839ab970efd77a68847a752bf5f28513a4329fca2";
+      sha256 = "ca9af7cee2c21bcbef97c44a6ee2ce68a3190c881bc807027eb791ea87643416";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/bg/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/bg/firefox-104.0b1.tar.bz2";
       locale = "bg";
       arch = "linux-i686";
-      sha256 = "b1b1774d8d6d5e646cb6d192ac64e556a6a877bba36752a2d953c7a4ee55143d";
+      sha256 = "e17bb7f0f92167ebb10846eb57e6219819b77163d394a2f49f115dc165b92771";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/bn/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/bn/firefox-104.0b1.tar.bz2";
       locale = "bn";
       arch = "linux-i686";
-      sha256 = "f701df192172811b8a0e2b6bf7e610c3cfa2cefa6634e236d61e2d2605642064";
+      sha256 = "519a91592fbaf50414ebc7b5806ffc860c335d528f38f05997b612d0dc5d9b2c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/br/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/br/firefox-104.0b1.tar.bz2";
       locale = "br";
       arch = "linux-i686";
-      sha256 = "74cb585aac9221145b01a5988502a1e55d71d8483b892873eb45b1d077d05fc6";
+      sha256 = "e5800c0448db34b16e295074fa64e0eeb985a07a86cf0f8f9510a9a666688b70";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/bs/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/bs/firefox-104.0b1.tar.bz2";
       locale = "bs";
       arch = "linux-i686";
-      sha256 = "283505bced9b4105d60f117fd23e0bfa3bd2d6da43624944b018c8d3d5b9f30a";
+      sha256 = "b7df9fd531106989beac172fe599747e74999df1433ece7593ce9bd7677c6509";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/ca-valencia/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/ca-valencia/firefox-104.0b1.tar.bz2";
       locale = "ca-valencia";
       arch = "linux-i686";
-      sha256 = "234437f223700f23c7110f5764af6b0048408e825c35a1a64e2950a9ec6f3533";
+      sha256 = "61d3c70bd35eab76a925e9f1e930ebbe8399c413e0db29a7de3b748dd0c85324";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/ca/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/ca/firefox-104.0b1.tar.bz2";
       locale = "ca";
       arch = "linux-i686";
-      sha256 = "4cfcfed42427f004a26a10acf70d9386b62aa844d800921f442571bf17586bc6";
+      sha256 = "85b37a6086c8065e78ec6ca1b4ef621ce93c0ba1db98a89b2020d930eff6c687";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/cak/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/cak/firefox-104.0b1.tar.bz2";
       locale = "cak";
       arch = "linux-i686";
-      sha256 = "538ac16e43f2dce285871a65b87a549756b44281223c3d8c77a547312db45b67";
+      sha256 = "529ef7f6a12f8cdcb15056c076f43fb9a1c3e54f0c3aa14b03375c7748dd50a9";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/cs/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/cs/firefox-104.0b1.tar.bz2";
       locale = "cs";
       arch = "linux-i686";
-      sha256 = "bc5f85c95a7b941d4073fe58bb816ae4d689119e8332daf48583059f25d797b7";
+      sha256 = "dd7848917f025ce5c40767b276bf41a065e38725092ff2f49bfbf0d4ac84688b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/cy/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/cy/firefox-104.0b1.tar.bz2";
       locale = "cy";
       arch = "linux-i686";
-      sha256 = "2a40a6ded195d7f08a7d9bb6d89d5ed2c24895cdbdedc40f4eeb81accaf75833";
+      sha256 = "fcff38701b74e851894fc74fc97b77d997d3db2777068ef9fc8200763028157f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/da/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/da/firefox-104.0b1.tar.bz2";
       locale = "da";
       arch = "linux-i686";
-      sha256 = "b7407dfc2bd4d912ce897dbf0605ffd25fb15bfe7f0f2e34bf63c1593468f8c8";
+      sha256 = "95357d03294ff1881acdd1edc68102d5ca45b2f95d7779c9c5b2d15ba63b1743";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/de/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/de/firefox-104.0b1.tar.bz2";
       locale = "de";
       arch = "linux-i686";
-      sha256 = "4ce786beb493fca8f3a3fe9452d4e33c429923e8fb5ddfe77da4505d7acbc16f";
+      sha256 = "4869768c9143793e30bb91f2ec4c989642ce091a163c62f30b38bd923723420f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/dsb/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/dsb/firefox-104.0b1.tar.bz2";
       locale = "dsb";
       arch = "linux-i686";
-      sha256 = "20a57f40a3e807e7547f32f7f9fda5a62c576a416f260b924610b4eb963e1c8a";
+      sha256 = "f63235c1f40b1e4f5549b65469345d4c46ace424b9258ae8a2939649e72e1258";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/el/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/el/firefox-104.0b1.tar.bz2";
       locale = "el";
       arch = "linux-i686";
-      sha256 = "4816326cecc9b1341ce58e5fa52122ecfbd2df2537d0e40e91d62eed9bf9071e";
+      sha256 = "38b804d718a6f8e973c18edc04f9416983ad3c71121b273a937f3a6510751af0";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/en-CA/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/en-CA/firefox-104.0b1.tar.bz2";
       locale = "en-CA";
       arch = "linux-i686";
-      sha256 = "87c69491ea4d30d95623979d4c8b0c871a0798d8587f99148e70ddb4d099961f";
+      sha256 = "fca6808450b646a8c808e6435d7c93950cf1b9b34453e2688ab64805c1b094e5";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/en-GB/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/en-GB/firefox-104.0b1.tar.bz2";
       locale = "en-GB";
       arch = "linux-i686";
-      sha256 = "ed59c47729fc6a810021447b25bcb463c741fe1b84db219f42b06cd40abd7a19";
+      sha256 = "b06febd0e75bec666ab2a3091389c24d0e951a25a2d9df6b25a069754f5bea51";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/en-US/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/en-US/firefox-104.0b1.tar.bz2";
       locale = "en-US";
       arch = "linux-i686";
-      sha256 = "88cbba6210bcfe91d0c32f80c0640fa48832b1ddd34050c13705b57649417ada";
+      sha256 = "5299c5c2f41982f15ec4085a22cdb69bc33956eab156b410ed6caf815b4322a6";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/eo/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/eo/firefox-104.0b1.tar.bz2";
       locale = "eo";
       arch = "linux-i686";
-      sha256 = "6e8e6fc57c70df8785d00a88c9d73c02e7d164143bd6377c72ee66aff8c6eac2";
+      sha256 = "79b4f38b59a4d7f09143064d415dbb8c2fe7be3e1c5613ed86656bf45b0b995d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/es-AR/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/es-AR/firefox-104.0b1.tar.bz2";
       locale = "es-AR";
       arch = "linux-i686";
-      sha256 = "4cc4808fde08337f5cdea5f6134f8115045e8eecc3c7d9cba89b4e526ae554a4";
+      sha256 = "dc9ecaaf79cfc2701c445a3e7319070964c27ac39eb9c16135bf2e3f990d9246";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/es-CL/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/es-CL/firefox-104.0b1.tar.bz2";
       locale = "es-CL";
       arch = "linux-i686";
-      sha256 = "13d0f2bc69b1fbb18c521ed9d356be7343acc659f5fde121e2baffa8b2569fc8";
+      sha256 = "e65e15740da8cf6d32fe326d20d3b55659176ae96fcbc23e48a5c91a09af7064";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/es-ES/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/es-ES/firefox-104.0b1.tar.bz2";
       locale = "es-ES";
       arch = "linux-i686";
-      sha256 = "858fd45ef5ca802efaf623a4c35e2c4263598b2fad0b4d3615234216970724ff";
+      sha256 = "9c5b614f882abbd79ff621510b197e1723d6728b734924bc23152cd3d743d783";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/es-MX/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/es-MX/firefox-104.0b1.tar.bz2";
       locale = "es-MX";
       arch = "linux-i686";
-      sha256 = "eff518690af53980f4a5be0222ed141baa3a49ae25c01b3abbdcbba87c1b7aaa";
+      sha256 = "76f60cdcac7d940df5c0d0d554342fe750ce0975e58834ecfde70dde4fc73489";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/et/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/et/firefox-104.0b1.tar.bz2";
       locale = "et";
       arch = "linux-i686";
-      sha256 = "51f3b5653fcf87c245a99f7fe8858df02ab87a3337ca461cf1531bc11750ff98";
+      sha256 = "b7681f86f65ce4b12b0fa7cab833ea551d84326028fda556927e0df2eb99c86a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/eu/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/eu/firefox-104.0b1.tar.bz2";
       locale = "eu";
       arch = "linux-i686";
-      sha256 = "3b6cdc5bbadbc5212aec4f9d552e4afbb73a748fb8bf3b03c398ec1ed954a0f5";
+      sha256 = "d6dfe47c9c02d2e3276a86a254679758012c7ca6c8e031ae92a5e4647bc2a7b7";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/fa/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/fa/firefox-104.0b1.tar.bz2";
       locale = "fa";
       arch = "linux-i686";
-      sha256 = "49dec37cf464635ea25a02687bd21b2ffeb6887fa36cb385cf9063497b002b44";
+      sha256 = "1717dfee4115b62e2d00699b2c6ececce9868bded7b011a6420d9f0ef4047470";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/ff/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/ff/firefox-104.0b1.tar.bz2";
       locale = "ff";
       arch = "linux-i686";
-      sha256 = "6e0c224222469fa4b099f205da87cae66870fed3241160b0fa9f53a75f273378";
+      sha256 = "3f2838731296ce68b51cf9544b0b3a8440df1afb2fda7b7ccd0019e9173b7087";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/fi/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/fi/firefox-104.0b1.tar.bz2";
       locale = "fi";
       arch = "linux-i686";
-      sha256 = "5e7143241f1a7991921ac3ec3637db229391b0310897ff0d26c9af76da90d45c";
+      sha256 = "ee7b98145010be1fe6fa7938c86e17a881122d15e5bdd6a6df7cc09524307037";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/fr/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/fr/firefox-104.0b1.tar.bz2";
       locale = "fr";
       arch = "linux-i686";
-      sha256 = "949c2a14c8f681aa7dc6e257b0d0e17403eaeb46df4412d824135233b25c7db1";
+      sha256 = "94deadc59b9520c5955cbd1eb9b532bc62ee418749d1b7ed24f44776c59a4ab7";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/fy-NL/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/fy-NL/firefox-104.0b1.tar.bz2";
       locale = "fy-NL";
       arch = "linux-i686";
-      sha256 = "25106b51189e1fa251aab506a7e0a6094be743ef6ae05166e02481a10d462a79";
+      sha256 = "8f2b46e1e04a984f7cea175cb302a27b4f051e3b9f3887f6b44c9735eb00d978";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/ga-IE/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/ga-IE/firefox-104.0b1.tar.bz2";
       locale = "ga-IE";
       arch = "linux-i686";
-      sha256 = "14e6f89ac60eda1da257bb9d15ff0bd01b72b6fb475e627e28acd22c44abaebe";
+      sha256 = "86d12ce87f34258101bccdd14f23b554dcdf7ffa5bf0180e75f52aaefed9eb5a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/gd/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/gd/firefox-104.0b1.tar.bz2";
       locale = "gd";
       arch = "linux-i686";
-      sha256 = "d5bc984698f3176b17b31b059b7dd97e4c19ecb80b8c4332cb3fa96b18b69bce";
+      sha256 = "f9f02f68a73e6302184c98152fb5cdfd67d9c576cf2d7e758db740ef932e31b3";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/gl/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/gl/firefox-104.0b1.tar.bz2";
       locale = "gl";
       arch = "linux-i686";
-      sha256 = "ab117e7bfa3c28bc29361500f372405199a15bd9769d44315b2afd78c4446dbc";
+      sha256 = "cb77492a32c67af065b1c0f9e4b4eb9e52b459739abab4700a406ebff148cc7c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/gn/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/gn/firefox-104.0b1.tar.bz2";
       locale = "gn";
       arch = "linux-i686";
-      sha256 = "6a1a4236ed69e5a11a0594dd237fbdabd9d330e69da6bb35b1b953bcc2fab505";
+      sha256 = "14d2e63f5b8125bcc8c49fee6e5e48ffbd5253be02620aaed93bee37d691539a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/gu-IN/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/gu-IN/firefox-104.0b1.tar.bz2";
       locale = "gu-IN";
       arch = "linux-i686";
-      sha256 = "5984d23c797f735a3b9ad857f2bf7305a52e885521ad16dba5f254d636cb8df1";
+      sha256 = "000d1827907524cca71f96b8afad2d298c6e043a67ff5e00f5099d7606efcff1";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/he/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/he/firefox-104.0b1.tar.bz2";
       locale = "he";
       arch = "linux-i686";
-      sha256 = "0c3764b939068927390e54e8dc9a6e8684dbe72133c04d3e88263a00a6433509";
+      sha256 = "43c2e6bd16273ed214ff0a39ad088b8cc990b8dd4c1f8998c0c35a0245d4bd92";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/hi-IN/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/hi-IN/firefox-104.0b1.tar.bz2";
       locale = "hi-IN";
       arch = "linux-i686";
-      sha256 = "a435cb5512632c104593e7ccca750c69de7bd8657867ab01117c11b9b8cdc9db";
+      sha256 = "b0b245528cb90e75c106345a637592fb3363fe205e86379ec10e6334c8e424c6";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/hr/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/hr/firefox-104.0b1.tar.bz2";
       locale = "hr";
       arch = "linux-i686";
-      sha256 = "2e8f9c14f3daa7885204e265f2e63047bc2d3d3e0f9ab19048a4dc4e2b97e8fa";
+      sha256 = "71139bf9a8a2cdca9b9ab28c9881ccacc457bfe746a84b9601ab992e6ccd6e60";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/hsb/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/hsb/firefox-104.0b1.tar.bz2";
       locale = "hsb";
       arch = "linux-i686";
-      sha256 = "93fc017de876e21cc6791cf96a4c9a928de0696f422d4c927e60f32471f80920";
+      sha256 = "e845f27375595c9aa8231721537c7a838962004b06c398e9fd124a0da39f0fb1";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/hu/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/hu/firefox-104.0b1.tar.bz2";
       locale = "hu";
       arch = "linux-i686";
-      sha256 = "ad16639fe8627c314fb956e260966d93eb6d6e44e5fa67e211aaeb0c200f2f0d";
+      sha256 = "cd3d8599ca7646dfd2d7b8b748952662ab5105e078a55acacda8be52f43dd4fc";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/hy-AM/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/hy-AM/firefox-104.0b1.tar.bz2";
       locale = "hy-AM";
       arch = "linux-i686";
-      sha256 = "0062a8b908de8e6500826b260e741550546442ea44b906b47564f356c0b808cf";
+      sha256 = "9cfb5595978c04a63204d34c167db51099085c7e9ee2444a4eee40d38f754d3a";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/ia/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/ia/firefox-104.0b1.tar.bz2";
       locale = "ia";
       arch = "linux-i686";
-      sha256 = "84b8bfa1e5174ad263887b883d154f9ac0bbe7c75d15e737665b35118e81cdc3";
+      sha256 = "276d92314c96dcfac98005c2c1df81b2d9d8fb6771b71c7ab4621ea9bf8611a9";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/id/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/id/firefox-104.0b1.tar.bz2";
       locale = "id";
       arch = "linux-i686";
-      sha256 = "37dcaabdb6effb7e6f026c9e1c07b0e1bca8030a4d85fc40a1f14f8db2671222";
+      sha256 = "e68b4c6fe57a2ddba10d74c2dca9754a7713588948be3201171d47d3f8fb7e51";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/is/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/is/firefox-104.0b1.tar.bz2";
       locale = "is";
       arch = "linux-i686";
-      sha256 = "0544d22ce4b874eeec73e5fa2e7c3a35ef354d2feebf3adff5eb3bc515b58abe";
+      sha256 = "bbd802466c462452b10b303d27754b769a5ffd8979740c35360150d5168ea7f2";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/it/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/it/firefox-104.0b1.tar.bz2";
       locale = "it";
       arch = "linux-i686";
-      sha256 = "f77f82b9b55c8fdf067a63dc5e24b9c72db316d08e67e6e3df8d7485fb24a906";
+      sha256 = "8fccd0b73afb127c7f60d41174cf131e9e9c4e0b2f57e5e30ecc5e6d853fdb71";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/ja/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/ja/firefox-104.0b1.tar.bz2";
       locale = "ja";
       arch = "linux-i686";
-      sha256 = "0da68e1b0f67ddad3ba0b3749d8dacc5ab614085a881a308228c2896fdc8901b";
+      sha256 = "8bbc26f0e1ada492991766eeb71b523967e35a7dffb821f31483180a9ca1815d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/ka/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/ka/firefox-104.0b1.tar.bz2";
       locale = "ka";
       arch = "linux-i686";
-      sha256 = "d5b5236255e506da49bc6ec7795432475f971d4189e77bb8a2c02fdcb428c4a1";
+      sha256 = "0d28c070a55503d534db427152f7e5c525fc1e00412446e4c96d5b04071db581";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/kab/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/kab/firefox-104.0b1.tar.bz2";
       locale = "kab";
       arch = "linux-i686";
-      sha256 = "6f85def57c10414c5118b40c6af85bdf796351ac745bff3825aa03947e333b42";
+      sha256 = "e1896483f5a692f8e177efff774e1fce87f3f6145bc5103b964c4dcb3affeb95";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/kk/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/kk/firefox-104.0b1.tar.bz2";
       locale = "kk";
       arch = "linux-i686";
-      sha256 = "29a220b4e944f7bfecf100db3d20c07a6690e72cb15cde494090fe4feaf9eb67";
+      sha256 = "5f78764082fb473b08aa80cdc3ba4e181b1670abfbfefcddb9e4cea659708e1c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/km/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/km/firefox-104.0b1.tar.bz2";
       locale = "km";
       arch = "linux-i686";
-      sha256 = "d5f5c50ddbaaa8c56a6d0a1b5bdde6bad743bd60fcd1a4a5326bdad2f1812c4b";
+      sha256 = "7b8e54137d938677ad8b91d800619d0d86fa9868d8523af03433946e03cfaaf5";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/kn/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/kn/firefox-104.0b1.tar.bz2";
       locale = "kn";
       arch = "linux-i686";
-      sha256 = "9a147c821758a0d92ff2d5464a17c7a359b017ced980f6effc2a040ef46f9c4c";
+      sha256 = "dcf782b2268a2579fffc3030594ecbcd81f1edf2aba2f62588dda87bf0620339";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/ko/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/ko/firefox-104.0b1.tar.bz2";
       locale = "ko";
       arch = "linux-i686";
-      sha256 = "84be1288a591df4d8eb1130b09728c01d1c08263c3fa25f24bf075dd7daf6c3f";
+      sha256 = "4b882ef7a91d8fb29e9e7cb455badc870a20f2e46a3c18da118bd14a123a5c5e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/lij/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/lij/firefox-104.0b1.tar.bz2";
       locale = "lij";
       arch = "linux-i686";
-      sha256 = "e942398ca096e0014cbd479fd13a0210cb6feb474611c8686f4697e205fdeb39";
+      sha256 = "e298317419928ac7f72c23c553c85081ee70dc41493e5714cc7ce512480b1181";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/lt/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/lt/firefox-104.0b1.tar.bz2";
       locale = "lt";
       arch = "linux-i686";
-      sha256 = "9c82acb541f94e3c692aa673a9f458a50e796b1a3290abccaf7877fded88e920";
+      sha256 = "6a21ab70807fd7b35a7022a55a0ccf2489c387103e1bab4b403778749ccd6888";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/lv/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/lv/firefox-104.0b1.tar.bz2";
       locale = "lv";
       arch = "linux-i686";
-      sha256 = "b7aad1ff489fffd1e0f2d9f37e9662b9ca03bc37cb12b10f8c15b07c2b1cd03a";
+      sha256 = "d6946cd203e0564f37ea09404b62360917155f3befdf507538e3884c14a819a1";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/mk/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/mk/firefox-104.0b1.tar.bz2";
       locale = "mk";
       arch = "linux-i686";
-      sha256 = "0c9f078cbf131aea07d08bb87d7d1e97d766dca10c886f2146c579a333287b45";
+      sha256 = "49fdeaec43cad1798611bbfd3b75ef651f585c55fefb10f1be40fbb599348e96";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/mr/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/mr/firefox-104.0b1.tar.bz2";
       locale = "mr";
       arch = "linux-i686";
-      sha256 = "b7cb131c70bd1ffca9aefc79b1f366e879a2f057911006009d01b2230b673c4d";
+      sha256 = "bc11efa25fe27019b56130668946b62dd1b7cec447cfbfdf68f877517b2e374c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/ms/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/ms/firefox-104.0b1.tar.bz2";
       locale = "ms";
       arch = "linux-i686";
-      sha256 = "e0e779a4549087fb0a6273fb53dcc5ec3970cb41ae950e3c73937f57651cc881";
+      sha256 = "f810ea1a2eecc20ec99b2d729a0be2b6611b534665a732be334ad70080d3b60e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/my/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/my/firefox-104.0b1.tar.bz2";
       locale = "my";
       arch = "linux-i686";
-      sha256 = "01c8fe7e15710496ceb182c7b20d5e297061662562f7dde934d37d00cf5d2bda";
+      sha256 = "c79f9f829aa68c3496883e5e415406fb7dd67f6f6823abc81ba89b0075c2df09";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/nb-NO/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/nb-NO/firefox-104.0b1.tar.bz2";
       locale = "nb-NO";
       arch = "linux-i686";
-      sha256 = "6cfdf66f73035744d16b605af044ddf071ff9c23aa8bb339ee69a8332caf4d5c";
+      sha256 = "ab02fe34b7c86cbc21ee5ef8af4a08fea210b0389ae79e78171fab65143d272f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/ne-NP/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/ne-NP/firefox-104.0b1.tar.bz2";
       locale = "ne-NP";
       arch = "linux-i686";
-      sha256 = "3ce24f306b760f1dc36d9f29ec668d968a11b916a813fe76383de4c854ab658b";
+      sha256 = "f58f003cd44f754e9a3e96c16939c59edcdefa6505772d90e8c8d9f5e0955d2f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/nl/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/nl/firefox-104.0b1.tar.bz2";
       locale = "nl";
       arch = "linux-i686";
-      sha256 = "ff1bb13cd388a1921e2fb2077b9a8fda81fc8da24052102c9d0e92d237b6a47d";
+      sha256 = "a67ab3d5b2e00bd750626f69d2b3f95c914de2f4d9f22e0480f803b3e818518c";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/nn-NO/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/nn-NO/firefox-104.0b1.tar.bz2";
       locale = "nn-NO";
       arch = "linux-i686";
-      sha256 = "6a4d5cddfa2d893e8bc49d646d5acf33e293dbcc9d4fcf7ae64612c711a38f15";
+      sha256 = "b6fd4ead5c3ae8dc57b7eeadcc427dc7545e7b45ffbb5285679b0c9ff9498651";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/oc/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/oc/firefox-104.0b1.tar.bz2";
       locale = "oc";
       arch = "linux-i686";
-      sha256 = "402bb59938caf47a8a959179ba25a1cd2336230c445422c91613a13a9fd309aa";
+      sha256 = "545fe7b7334f6c2b3c912579a223e72f239f13b50d7f0cff909dc31da97e7092";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/pa-IN/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/pa-IN/firefox-104.0b1.tar.bz2";
       locale = "pa-IN";
       arch = "linux-i686";
-      sha256 = "1329e3919c2be1bb01d1c5ded75926e0ef20f6d2a92cd63160bc73c41d9b6ead";
+      sha256 = "92b714d07845f8ec398660f89b9d32d676f5fba586a88470ee2fa24362fafe5e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/pl/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/pl/firefox-104.0b1.tar.bz2";
       locale = "pl";
       arch = "linux-i686";
-      sha256 = "81c4d19fee9a1afa5689f9d7366f389aab3d79f87ef52f3d1fb6c7f7ca99f4f0";
+      sha256 = "e494482f16f69d592aa8d9db1867ca93867f821a8c26863676a21346aa35eece";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/pt-BR/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/pt-BR/firefox-104.0b1.tar.bz2";
       locale = "pt-BR";
       arch = "linux-i686";
-      sha256 = "54062b786cb73deb307afafd87c32e77ef600b71d9ed3cc963ea80ebc2befa12";
+      sha256 = "bba1699331eae3a6ddfc9a742c22a6a7f7182d2ffee88a1bcacffb699d4e36f8";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/pt-PT/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/pt-PT/firefox-104.0b1.tar.bz2";
       locale = "pt-PT";
       arch = "linux-i686";
-      sha256 = "0f90b7447dabe281c92f36c57cef2f2b142b993d6c88a6642b9e69478fb5a625";
+      sha256 = "aed02df798f7179d0e031ff568bb6fa2f511745e057e7c5649af3a2bc201b246";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/rm/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/rm/firefox-104.0b1.tar.bz2";
       locale = "rm";
       arch = "linux-i686";
-      sha256 = "8153a33fd18f61fdf32d21af43978c0ce731c9f1ba91952b651675e75743ca2a";
+      sha256 = "738675ff3d5c70696c3d698c7dea553a1afe5fc1cc4ecb0ddf2cd033ca92e2e7";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/ro/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/ro/firefox-104.0b1.tar.bz2";
       locale = "ro";
       arch = "linux-i686";
-      sha256 = "85c22cc99dcc7d002cc474509b0332fa9a618aea84e2896c23173404562c74d1";
+      sha256 = "a5de2f4eb6a34a40f674bc3afd44297884374c4a0cabce1dc4c05d403bbc8d0d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/ru/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/ru/firefox-104.0b1.tar.bz2";
       locale = "ru";
       arch = "linux-i686";
-      sha256 = "823b9319173c68b089e59901a5cd1b3e18ae01404781199e41bb13c3334a3cc8";
+      sha256 = "49246a6bda45cca0fec69aa8aef8c4a7c0d95a8a537e6264d1b44bd013b8ccef";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/sco/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/sco/firefox-104.0b1.tar.bz2";
       locale = "sco";
       arch = "linux-i686";
-      sha256 = "5d2114b689c5d70ab569586e416a84d5dd305ad7c93a61d5d93479df91cc9e26";
+      sha256 = "ee21ec49b8996dc61222ba56beab46a4fe949e60bb9f10314312cdbbd43be26e";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/si/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/si/firefox-104.0b1.tar.bz2";
       locale = "si";
       arch = "linux-i686";
-      sha256 = "530dcd5b385acf913f4a2a514abf397b4c745c352876c64a41fbd94d8ad11fe3";
+      sha256 = "04a099cd4be8166c1d137d576c0bd0386e1cf872f907178c3fb8efe2c6d37d20";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/sk/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/sk/firefox-104.0b1.tar.bz2";
       locale = "sk";
       arch = "linux-i686";
-      sha256 = "0c0c4509b99bcf7cf7a1c84d6ddf8d6a938f1e2a5890fd48c5cf37e5ef51ead2";
+      sha256 = "b4d1a8bb9fe697d3c68bf971a932104e49e92602ccb4d433399c64fce1759acc";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/sl/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/sl/firefox-104.0b1.tar.bz2";
       locale = "sl";
       arch = "linux-i686";
-      sha256 = "26984e682c45e96b9576ee10b9721ce76796a84cfddde611596bf88f08a41b6e";
+      sha256 = "85c7f1307017efa87027980c32e8976d2b996d6b0f43b00128c58b301ec15097";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/son/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/son/firefox-104.0b1.tar.bz2";
       locale = "son";
       arch = "linux-i686";
-      sha256 = "abff318065a9cabdd4bb21578cea8f177a74681c182a0339caf2c2621e85e5fa";
+      sha256 = "d8845f2cbab5e4d67f40c1e2ac5945eba7924fe2d1c9661a8b1118f6794f229b";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/sq/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/sq/firefox-104.0b1.tar.bz2";
       locale = "sq";
       arch = "linux-i686";
-      sha256 = "4a89f4a22cc9dd75015e331a8498d831a5db61216aa0848cbcfff10dc0d63d88";
+      sha256 = "8d07f935fc1eb1a4fcb397031736ef49f16cb373f4ca0d3aae1291ae34d9b483";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/sr/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/sr/firefox-104.0b1.tar.bz2";
       locale = "sr";
       arch = "linux-i686";
-      sha256 = "f99502cb31fd72e46a643fe475782b91505f8935dcd767bf5b23b451a2ae0955";
+      sha256 = "d1ea735387b4502bbd826a8f90f78c6b123f11d5f7e2d27c272d04d877675777";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/sv-SE/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/sv-SE/firefox-104.0b1.tar.bz2";
       locale = "sv-SE";
       arch = "linux-i686";
-      sha256 = "e5fc48d7fb439c0d4e4ac642e97ba3979b9ad5d7bd2e567f76ee10133b00e40a";
+      sha256 = "d105009e19609676421559f76a71657a153dad48acc9b1fc2458ea7f481ff4cb";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/szl/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/szl/firefox-104.0b1.tar.bz2";
       locale = "szl";
       arch = "linux-i686";
-      sha256 = "95f38b50d6a99c82998b2b4fc98572cec67266dfd2e0aad92c8609b5fe58529d";
+      sha256 = "a2021b9dbf4916b981fee54797105430bc986e0ca0cdac9aff12ae4509ee8228";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/ta/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/ta/firefox-104.0b1.tar.bz2";
       locale = "ta";
       arch = "linux-i686";
-      sha256 = "fabf6f110de00035e5bd01fc168eee187b2d34376060bad7583aa11ff8de8605";
+      sha256 = "f168a37f0012f606d07a3bc0b06310a37fed4669bf5c1f88d76b93a68363cac3";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/te/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/te/firefox-104.0b1.tar.bz2";
       locale = "te";
       arch = "linux-i686";
-      sha256 = "7081ef2996508f9b008cdf4abd9df683b3192693a3d0861dee47a2d78003702c";
+      sha256 = "2276ae1fbe3922c45ae72ca4537ab08ae9cfb3e97053e497a7074ccf7f5ba98d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/th/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/th/firefox-104.0b1.tar.bz2";
       locale = "th";
       arch = "linux-i686";
-      sha256 = "94c35cce77ac4c80217b0bb53a5060f7a6985cd3cfe86eadde6ce02481f43bae";
+      sha256 = "ec1e150e4349265f610e64b232c28795ab1f3631498a02525e2ae4e8c701e09f";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/tl/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/tl/firefox-104.0b1.tar.bz2";
       locale = "tl";
       arch = "linux-i686";
-      sha256 = "90cceb3c720ae1f77c4c20a4d1e619e31c61cac32cf47402d1d15d670902409c";
+      sha256 = "ece0e2f49e9b6da3ffab08741672dd14dec7ed7803cb86b24740d03926ce1bb3";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/tr/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/tr/firefox-104.0b1.tar.bz2";
       locale = "tr";
       arch = "linux-i686";
-      sha256 = "a4a16456fdeedbc2048b2a5f531bcfa88023282c9c0bd7ee18f2ed84eb3660d1";
+      sha256 = "3221b65e6b52b38d090a9117cccdaa2b9c1182def0c0b17451dbec665c55c471";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/trs/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/trs/firefox-104.0b1.tar.bz2";
       locale = "trs";
       arch = "linux-i686";
-      sha256 = "bbea5565fa318bbd724a8c94622cf22fdbb0b090fa5848f70acda81d392e99d2";
+      sha256 = "6d0106531d614f0f78626da3a322fee7b2c0bb98cc683cee956d6dc075e87228";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/uk/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/uk/firefox-104.0b1.tar.bz2";
       locale = "uk";
       arch = "linux-i686";
-      sha256 = "07974a93bb5703e423b56b700e4f36a46700094902a4d1b778b3e3b18278c4c8";
+      sha256 = "ed35d2bde4bfeee449e1d05622fff74d01696566470fc9c12fc1172f6ea86772";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/ur/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/ur/firefox-104.0b1.tar.bz2";
       locale = "ur";
       arch = "linux-i686";
-      sha256 = "b6b126f9bd8f2b32a58af8fe4c5618ec2b8db5b66103a14cc14810a835d900db";
+      sha256 = "dff00e3de5e20431d232fd0723659f805018f0c0488fa441f69061c671731d0d";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/uz/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/uz/firefox-104.0b1.tar.bz2";
       locale = "uz";
       arch = "linux-i686";
-      sha256 = "58878ca872e577fcc94281cd206164748c414b4b93d8dd2e0279c6ee87d1a45c";
+      sha256 = "782b7745898514b3c71fa5bea175837e3fb2d617f5647bdb12efb98e4b4935b5";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/vi/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/vi/firefox-104.0b1.tar.bz2";
       locale = "vi";
       arch = "linux-i686";
-      sha256 = "fce3d8537ab36c22c8400752d41d241446cd1bc25e6c277305f8625b119dfaba";
+      sha256 = "a747c803b762640c9255073cd20ea28cdae7bc5a14b214843b9fd1aa290caaac";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/xh/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/xh/firefox-104.0b1.tar.bz2";
       locale = "xh";
       arch = "linux-i686";
-      sha256 = "b2b4f8d1b0f2ca07c7d2de7d4739708e8cfe0ae9ce95f3f4e2c7fae18300009e";
+      sha256 = "b097826a0c869d7964ca521e1bdb5360e625319259c104390361d28275da4205";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/zh-CN/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/zh-CN/firefox-104.0b1.tar.bz2";
       locale = "zh-CN";
       arch = "linux-i686";
-      sha256 = "7691ad95d01f452defa526c6ded05185f438377b801aafc950ecd14765de0e34";
+      sha256 = "baa4e3352824642eb15c8c5d0802b8e5d2b633d9d09eb655d464e0bc2f1253eb";
     }
-    { url = "http://archive.mozilla.org/pub/firefox/releases/103.0b1/linux-i686/zh-TW/firefox-103.0b1.tar.bz2";
+    { url = "https://archive.mozilla.org/pub/firefox/releases/104.0b1/linux-i686/zh-TW/firefox-104.0b1.tar.bz2";
       locale = "zh-TW";
       arch = "linux-i686";
-      sha256 = "681f50212f3beb93e29141c4cf6e266f5ba1aa07254505770a38317e8bc8e7e1";
+      sha256 = "40a61cc34fc76e243f832673d7274905a9944f57325498f4c3ecf4dd4e67dc5f";
     }
     ];
 }
