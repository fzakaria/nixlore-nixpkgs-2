From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] thunderbird-bin: 78.3.0 -> 78.3.1
Date: Thu, 24 Sep 2020 08:29:37 +0000
Message-ID: <98628.patch.0ab3e526c9bc@nixpkgs.nixlore.dev>
In-Reply-To: <98628@nixpkgs.nixlore.dev>
References: <98628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98628/commits/0ab3e526c9bc66934a53c3da73211c9d85a7ce29
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../thunderbird-bin/release_sources.nix       | 530 +++++++++---------
 1 file changed, 265 insertions(+), 265 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
index 2c7d1af67124..4540943c7b5d 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
@@ -1,665 +1,665 @@
 {
-  version = "78.3.0";
+  version = "78.3.1";
   sources = [
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/af/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/af/thunderbird-78.3.1.tar.bz2";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "e8a584fc47b5a41338ca4f4938ce4ffb99b00ddc8e83b3b5baa19f778c784e2f";
+      sha256 = "dc14e5319ecee546f10f7decca4489718bfc94bc30f8b08e9571ef2ea6a3d6bd";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/ar/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/ar/thunderbird-78.3.1.tar.bz2";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "7c6ca8a36571e2361f2d4a1d3c95e4061abaacaab9cc342ff095e0f7bbaad325";
+      sha256 = "c2b3315de4d006ca44e3c5a68ed8e77024b89de2323970d4615490b86e0fdfd9";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/ast/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/ast/thunderbird-78.3.1.tar.bz2";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "e7b47cb0ad29611611d201441ddc45e04823bad143cda1a5a94b9832382f9130";
+      sha256 = "0ffaca9fdce6bd88a0a850e149f1e3fc4e2cb167c637af7f9d674616038cf0a3";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/be/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/be/thunderbird-78.3.1.tar.bz2";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "26f72664c546efb17bdccd244efdf7e86690550fe165155039530ffb0d4c2aaa";
+      sha256 = "e52c73a0e1a93d6cb51004dd041f88213658673adfc67860f9550ee39adf9250";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/bg/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/bg/thunderbird-78.3.1.tar.bz2";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "0e38d87d7eccc6af7f5894128b4b51418bc841802709693095ec5d7d1bb5b8a4";
+      sha256 = "62ceac4d1085e1fcbc2446069c6b667be8391a4be5ade4b5f78107ddd3fcc170";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/br/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/br/thunderbird-78.3.1.tar.bz2";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "39fa92e9220c92016281340ba2f05cb04a62fa0ca6ed15f7e12e02ad143c1e0d";
+      sha256 = "0de6e27f09912f549e92136d46e02fa3738a3177897dd34e2858ee56b803224c";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/ca/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/ca/thunderbird-78.3.1.tar.bz2";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "80125296e56ebeaebf15e6b32724814e82e265dc7fe2394820d1880911ba82f0";
+      sha256 = "ace99257cea52ecf6f99d9a819cf343a23b74e56c1f0bf2a3e66600dbcded779";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/cak/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/cak/thunderbird-78.3.1.tar.bz2";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "fef1db95465636c18c1c8340ac66ff88caad4ea35b51111c1cb8650d9deb795a";
+      sha256 = "f39736d27349ba66d142d61070e2c37c4c0a463a1cf89ea72fb1cabb264d38eb";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/cs/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/cs/thunderbird-78.3.1.tar.bz2";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "4ebc2e7d28fde8a9f6eb878406bfd981f56254008f3276cf8d17dd24e5c45a0a";
+      sha256 = "a068533fc0ac55972956aa9a9520f403df9519bc291c5102618476f249c911a7";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/cy/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/cy/thunderbird-78.3.1.tar.bz2";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "4c4cd7ef87c9e83485678bcd1075912f36ac4a38a55b0fb9eac87e387f64de7a";
+      sha256 = "bfd66cda463454684865f055339072513fc4b8774b34e96f3c799c6f555122fd";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/da/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/da/thunderbird-78.3.1.tar.bz2";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "8209046080482641ce6866562c8bf89733bc008437f9cc88722f0a9653c46f0e";
+      sha256 = "885bdd4063aa9d8d8dbd352af7291208766fb864b9989b68bb2fa038d314bd8b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/de/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/de/thunderbird-78.3.1.tar.bz2";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "83d5532906fb8910ed177008633e073256f9a3fa8da37f0c6896c6d9a0547699";
+      sha256 = "f1d9d91e6a4ef5e3945d958457e96cedde86a0f3b62ac5aee21eeff54c40c999";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/dsb/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/dsb/thunderbird-78.3.1.tar.bz2";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "0e33d1505de3f434f6455f4c77b917fc7396652aeb1d961816bd0aa1e74a5bed";
+      sha256 = "73628a6c666f69529b04ea8c60dc2fdffce17e9cf13ed6e3af24c8443f093b74";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/el/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/el/thunderbird-78.3.1.tar.bz2";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "4a1f21553fa491acb123ad6a9e7c1c65977c92d6f6ee578dbef48b953ea56408";
+      sha256 = "ec532079ebac4e8ba6e58e97d0c7eb1d7f5e0e20c1563985cabd03101dc2c995";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/en-CA/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/en-CA/thunderbird-78.3.1.tar.bz2";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "d01635ba46605d1a2589f2bc7627b43675374928240698305e5cf7cfc8392b2b";
+      sha256 = "1a1366cf35f9ab6b39300405538590e55d6a0833e406a61c9e3924a72adc2bcc";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/en-GB/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/en-GB/thunderbird-78.3.1.tar.bz2";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "d681790c0bb5aa4e8a81d002ec6d9003877c64e026a86f613fd649f2ad42af9e";
+      sha256 = "1f62e839e1fff1c0a833ad2ee73fc72542bc3723e0e368ac1d9f153378da8859";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/en-US/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/en-US/thunderbird-78.3.1.tar.bz2";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "6ccada557f18f5adb4a540423b005a91a1f33ef5a92b17fd38eaa40b2e7197e0";
+      sha256 = "c46a8dde6a03c9588d0101354f2a09123d940bce507ea0a693807ea825b5edd1";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/es-AR/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/es-AR/thunderbird-78.3.1.tar.bz2";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "51fbb813a209631769b1835773ee656a61a62c64f11357edd36ef2edc4b3758d";
+      sha256 = "3885122a529f8cc9cc7a579696f6e74f0d42a37309f44a33a18dbc99d01a433a";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/es-ES/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/es-ES/thunderbird-78.3.1.tar.bz2";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "fa15cbe049dabaec8567234329d1c24bef726d6e8c09ebc33f19cfad157f5953";
+      sha256 = "d61e5d9e82f52de243cecfc8ccf0ec4476e3309167a33f9c4b7f513c31808527";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/et/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/et/thunderbird-78.3.1.tar.bz2";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "69bd8968d9d9cc9203263091c26955df9bab6682867f6c2da2ce95614a231054";
+      sha256 = "1ddc1fb310c75104c2642c145f9250fbffa834d5a9fb100c12c2e3ea31955321";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/eu/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/eu/thunderbird-78.3.1.tar.bz2";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "ecd39147ecd5271a4d6b48cfff46cc1434992359b68b63e9bb0a32fd20b1959f";
+      sha256 = "fdb2fd4d1650edc40f193c028a8bd6ac832742a383a2537f7cf7244f8d736717";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/fa/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/fa/thunderbird-78.3.1.tar.bz2";
       locale = "fa";
       arch = "linux-x86_64";
-      sha256 = "46dbd0ec795e63ba32a7a3d10a40fda43276c8c11a202d1688202cdf152f5862";
+      sha256 = "7ea9ed9eef1167792c2468372bd5c35a9a36401ec40d63a14a8b3d86cb6f6687";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/fi/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/fi/thunderbird-78.3.1.tar.bz2";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "88d502d3c96129f1ae092bbe40bdfd880fdc84c4bed593d027f904dbdb5cfec7";
+      sha256 = "efd073de097cb5f82a26a239fbb360b653041a48bf4c98e983b2fa9675e8c64e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/fr/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/fr/thunderbird-78.3.1.tar.bz2";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "41074accb08f723accd88296f417ca9139eb338090ededf976e75f29b2433944";
+      sha256 = "c07c981bc7fa69a10b3c78602e5cff029860b90243ccc3270f7df56505163b81";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/fy-NL/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/fy-NL/thunderbird-78.3.1.tar.bz2";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "549182c4123fb95ef526c21badf7f5229afa14b9b48159ab7769cd615a4cd5d5";
+      sha256 = "433912fe6bf0b36788f55f34d28cc56dc9a9c6f19684132e4ce51def7b968097";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/ga-IE/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/ga-IE/thunderbird-78.3.1.tar.bz2";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "44e1144d9ece9328c74c7e8cabfb3660b004aee542d996e5ec1ad4404617371e";
+      sha256 = "36a890c2aef942121a0e0717118328668d51961d506eab833141cb80c826768a";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/gd/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/gd/thunderbird-78.3.1.tar.bz2";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "a66ddc5474f2fd3857d83633972f6ad33cc23a4e371adb3de1ac063287f97e30";
+      sha256 = "146853c4725c744d636acfcae4fdb3e65e2f37bd15d5abcbe105bf7ef8854b2f";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/gl/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/gl/thunderbird-78.3.1.tar.bz2";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "efe1bc2ab7a513f7ac4f41a5d963fdd2ecdc9fb7afa2a6f792efad46423cbf59";
+      sha256 = "32f7c157a764c58a4b2d7aa45388919553300e6c0212ac1b48f30121a04332ee";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/he/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/he/thunderbird-78.3.1.tar.bz2";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "df24d7d466c2ba2bd750ad5c55f9ce8c5ea5ce845a2f7040492a847dad4153e0";
+      sha256 = "49e44de01ad2f13f1c2f82d137a1eab13d5800a1f72d7eb99514ea3d8bbac1d1";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/hr/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/hr/thunderbird-78.3.1.tar.bz2";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "32fa27101058422448b0d1d154611e71fd96df76ea19ac224ee57cb908409ca7";
+      sha256 = "de3df9903e42dbaa6d2f98da953ff141ac81728537c94505414c7df0721580ab";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/hsb/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/hsb/thunderbird-78.3.1.tar.bz2";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "ac2f378b764687e6eee65ffa3c6492cde6252811bccf91a41e9cc11110477593";
+      sha256 = "3a851331fb698a7f6b5e54b26bba180f9952d55c29a0f8387e2637c0d8a83c79";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/hu/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/hu/thunderbird-78.3.1.tar.bz2";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "f53e70dc6080c60928419a4035052afec7a1a9c68d43ca34fb42ee9efc0078bf";
+      sha256 = "bbfeee0ce02dfc34012c994d914c69fe6a7d5b4ff0e36bc9e9ec453edc756725";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/hy-AM/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/hy-AM/thunderbird-78.3.1.tar.bz2";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "77a12d688294fc852a5edaafed5936475b25ed546cbbc4bc9cd36f3ec6ce7506";
+      sha256 = "b43ca227a53d8587da34219b02c1bd58f8ed23d63e425cd4911c5e1caa3a5254";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/id/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/id/thunderbird-78.3.1.tar.bz2";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "d2792ba2dc2735c97a3180af031a7da43cd16cbe5c256552c6d840b7afa2a136";
+      sha256 = "87ed1fb328b592418c515ac16dc8c45349c2dba4c69f8552f3e1f2aa9753bfca";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/is/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/is/thunderbird-78.3.1.tar.bz2";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "92cdf6bfeb024e225efff05f555baf3013031496f565dd7ef658fdf9a3e7e230";
+      sha256 = "acfdf1a9dba0372966c82aa3629b5488111b8592b26aec3aa5162c6527ec29a6";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/it/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/it/thunderbird-78.3.1.tar.bz2";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "47e9be8bd47567b78965438a3eaffc7350fd3ab6ba1a126973e0f53d92adb57f";
+      sha256 = "04480c988c1518b7d2dc06c836f42b4bbbe243df7014a332d195a774fbafbd93";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/ja/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/ja/thunderbird-78.3.1.tar.bz2";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "cbee18ab111ccf3b227ef91c38abed053f1e04bb29d263becb1864cdb4660c9c";
+      sha256 = "a8041d9fc9c2e25367682b0c8d3343cf1a748d32616d4befc2ee3ab0cec24ee6";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/ka/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/ka/thunderbird-78.3.1.tar.bz2";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "6956a89db0e0148deb82e1d550ecfc270ebf7a3856776c9c8b3bff889b0ef624";
+      sha256 = "d6df8809fd92b9a70a4cd95a035abbb14e0c0e8869034d3c90e50b2e531fa4d4";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/kab/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/kab/thunderbird-78.3.1.tar.bz2";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "37e011a3103adafe9a89883ba02d5aa91962b4449be9918f79a8dd75bed4c404";
+      sha256 = "6170fb0321369588af4417ce8ac25bb74ec14c932a8ecc22119f3c7d15bc9336";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/kk/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/kk/thunderbird-78.3.1.tar.bz2";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "4ac58a7e5acf773d0184aab3b32bf9e93e917d8fc0edbcae3fa1811d10b27cd4";
+      sha256 = "a3a9d5e5c1651f0d46fb6c3d74e87cbde964f2aac9484dbe0b12afabb66adfdf";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/ko/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/ko/thunderbird-78.3.1.tar.bz2";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "a44e7fbc5914d6fb990a7cc248f395d5517df8f2878fee4d7c9488eee5b8e64d";
+      sha256 = "729a243dd4b5ab5dfd615228875ebba18a8b99d34ade0711cb7c1d2f4534b11d";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/lt/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/lt/thunderbird-78.3.1.tar.bz2";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "2f6c29fb552d3b577d77c14771bda5a99738d98659565fcca31694f85729319b";
+      sha256 = "df653c6a2af688591a1e549fddf29f176046723601e5ef85633f69105f5ce23e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/ms/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/ms/thunderbird-78.3.1.tar.bz2";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "8d95f02c8cdcc093de64cc602f3a4e43be467c0ad2d72065e0672c0f9395c3a8";
+      sha256 = "278252b8d98cc29ce713eb00f59c87b54a324a0d3e833434a9912b3e1a0cd796";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/nb-NO/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/nb-NO/thunderbird-78.3.1.tar.bz2";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "e2b7fc129209f62a8c6147ce14bc84f54c362e149ca9dd4b6595b8bbb7f5f311";
+      sha256 = "665760b1c1035a831624c690053c5400d0ae93e28bc04a50bcc8014bc0111f5b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/nl/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/nl/thunderbird-78.3.1.tar.bz2";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "3b2afba6b6841e09dc4db7af70e8fdaf7ccb820ec46e802911fc4b10dcd400b1";
+      sha256 = "466cc2363465d0e3b6e80a9b3a27faaf010f693ed6b8b26f99610c1b4943db10";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/nn-NO/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/nn-NO/thunderbird-78.3.1.tar.bz2";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "458fe7cf30621a83d950698a49ac937a14044af2f2ee5704926c0164cd5cc4bf";
+      sha256 = "32f6aedcc9c9dad560e84c6de83452808e87b903c5cf69834f3a315ff560503c";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/pa-IN/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/pa-IN/thunderbird-78.3.1.tar.bz2";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "dba25eb862e80db5708334bea62e795511f0b769c0fafb0f48804f06ce835067";
+      sha256 = "12073cbc4476a11c717a35f8281d9e8590f7eb35b20faf46aadeb41ffd875bfa";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/pl/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/pl/thunderbird-78.3.1.tar.bz2";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "b33eafd9ad827bb8b99c127dfcdd18c4c7063b672d06a2c04034f79c0453b062";
+      sha256 = "3b8131571d497c6479615c48f908f324a76b297f9f0430eb18228283ab4de198";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/pt-BR/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/pt-BR/thunderbird-78.3.1.tar.bz2";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "3f0ad3c5f476c3c4fc284bf52cfca1bc8c9fefb3b0fb57a62bf0ead44e97f6a4";
+      sha256 = "618abb8f3e7c48f33002e4c99f05769b66036331a040ff395c65fd1dc9d60dbf";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/pt-PT/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/pt-PT/thunderbird-78.3.1.tar.bz2";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "e00156246b5b370f21fa5c6c6f76a4f3f24450216deca01afb132a88a7685f31";
+      sha256 = "a43ea5f9181d9a7abc977ae3b0f5a20215c45d8d3e9baeae581ef15be0909489";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/rm/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/rm/thunderbird-78.3.1.tar.bz2";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "7645eec7772e33e14a11516493a54079923c459b25f327fef1d6056df12e041a";
+      sha256 = "69ea896f45830fe8eeb08e2244579a7454fc18fbdbafe781331bbad97ca4ccec";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/ro/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/ro/thunderbird-78.3.1.tar.bz2";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "e63bd8695f12187af15089fdb367ac960ec5381d558a65508402680f20972271";
+      sha256 = "751137453712a435060346649a3f16a2422379ab0dab9141add053e85f0de8d8";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/ru/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/ru/thunderbird-78.3.1.tar.bz2";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "44944b2ae9838c49710a0b46411adf5ce39b25e1806c3e35de9fa631d79ea896";
+      sha256 = "26f2d8b5704ee445835bb7a0f5bcec222359ea83d7d53fe9c9870e664fe3a70f";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/si/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/si/thunderbird-78.3.1.tar.bz2";
       locale = "si";
       arch = "linux-x86_64";
-      sha256 = "7efd1c975f9b5dd84b2d18063df27a49ff483bbd9d6936c145c0fcf01ac8c14d";
+      sha256 = "1f450ffc77cf5309e8b01646c90324b14cc465b5b7d04566f3ff6cc56506d202";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/sk/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/sk/thunderbird-78.3.1.tar.bz2";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "1712840259b63c154a559bd579ffe149ee6320aa18cb1498275c5b5931028546";
+      sha256 = "f95af873292f04fe6c224e24a68ed715a8e4015a81be7b45352363f16233ee58";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/sl/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/sl/thunderbird-78.3.1.tar.bz2";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "2b386674b7d0921d86bf1d4fe6e069464a47163dc9f64ac4ee781593a3956daa";
+      sha256 = "ae49c848187a5eae1d8e8bb3f3b85e9c51794a5caed2832a38c9ac38910c85b6";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/sq/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/sq/thunderbird-78.3.1.tar.bz2";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "fe4b55008a142aa45994d6c02778635e02cf65489a9c64e41c6f1ff44b2fe9b5";
+      sha256 = "aa10a2fa4c73cef05c2b0657daa27c80697cda70e792be56b09ab1f9a66f544d";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/sr/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/sr/thunderbird-78.3.1.tar.bz2";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "486f90acae8688e5a4a7d60d84e7057bb6bb8af7d6d3715eb0940de0a951f9f0";
+      sha256 = "92daea64a552175341b8223d9264a1bd5bbc5f3938f3420c8b81c7d0e9685b9c";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/sv-SE/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/sv-SE/thunderbird-78.3.1.tar.bz2";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "ee22d473baca639747ec4ecb05fa42937f6997c59e592b814bdbd4505c4b1be1";
+      sha256 = "d001f1c61dea17d34dc309f6a1f120c57d6fdfe9fd0b3d336b1a1493f47dc196";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/th/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/th/thunderbird-78.3.1.tar.bz2";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "31177d48dda461f8a0112cb62d157c9b49bca873f131a56af4940dab2fd1e514";
+      sha256 = "0f640917646cb88c90aa7f85a79942f0e9dcce70e5d6d65da7e2d4cabfb73fb6";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/tr/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/tr/thunderbird-78.3.1.tar.bz2";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "44bcd37c83bcb7105da60988b5b83cdfcf6b95db077226d4010e55c0944416af";
+      sha256 = "2150dc844df54651020d8ab4d43ba86d0624cbc06fceb12ab41eec5bafe7339e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/uk/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/uk/thunderbird-78.3.1.tar.bz2";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "09e204a10698ae3626f459415ce5373cb69c8acdfeb89a6a585ba14a2db084ae";
+      sha256 = "1d9bdddcd7e53d47e77c4fedef5f50559c45e61778e29fc98c04cc4538dcadd7";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/uz/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/uz/thunderbird-78.3.1.tar.bz2";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "5cdd367adf77562e6515d81280511f777d71d24c1e5056e39a7e0aee68560ada";
+      sha256 = "281f2cb9c35c5710c387fd17a6a55b85c29a01b3f1e32a2b377392566d821b55";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/vi/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/vi/thunderbird-78.3.1.tar.bz2";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "6e898a570d1fab1154e9cc64938245e57fbda54c9a31a89206fb383171372ee5";
+      sha256 = "1678dae6f876b7799f61701db64ab1aa4d6aa3c316535a04734ec7f9481d6042";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/zh-CN/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/zh-CN/thunderbird-78.3.1.tar.bz2";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "4da17de56b806ab6e76c01c58af87dcdfaf7215175c33af191a232875b4b2ed2";
+      sha256 = "42c8fcced2d06b91f402c6a9c12b48dc1b024f1a5b2d01aa96a80df088700656";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/zh-TW/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-x86_64/zh-TW/thunderbird-78.3.1.tar.bz2";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "fba53ae0f767231c9e6bb567af6abe638366514edeeabbeefe087a1a3f37b31a";
+      sha256 = "bbea2d5abe313825efd93e7fe8e63f5c73eeff72ab247b1990210256efee8aad";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/af/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/af/thunderbird-78.3.1.tar.bz2";
       locale = "af";
       arch = "linux-i686";
-      sha256 = "6571f52bd52c84c24f023805cf6c8101102e6369b79e0b89602b0f80f8dff389";
+      sha256 = "a54cfb6c0965d464ddfaa96dd214444ee51cea6c894e5efac236925d43de0be3";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/ar/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/ar/thunderbird-78.3.1.tar.bz2";
       locale = "ar";
       arch = "linux-i686";
-      sha256 = "ce2dac8ddda048faebb59a697af3041e0cdaf1acba3eb9eadf5d68fe68a87c4c";
+      sha256 = "4d79eb10a38b01539b0c6d31db50f69004fbe5816c09e876cc338984aab0496b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/ast/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/ast/thunderbird-78.3.1.tar.bz2";
       locale = "ast";
       arch = "linux-i686";
-      sha256 = "a75d47202663cf2be5266a5628dba37f377d360edd9f16c83681bf927a4a5271";
+      sha256 = "5aa985186c01afe978961b64d702d98a59851257b1a3cd3d9873b7f67dcf1f61";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/be/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/be/thunderbird-78.3.1.tar.bz2";
       locale = "be";
       arch = "linux-i686";
-      sha256 = "2e001d467e265ed45e1edd2ca7be727c9519ab573be17bab30f9fe8e9e22f922";
+      sha256 = "08d6da278f79b3e7c0132b8aec649b804d3a64b0d5c02223b66f83061e421c6e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/bg/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/bg/thunderbird-78.3.1.tar.bz2";
       locale = "bg";
       arch = "linux-i686";
-      sha256 = "831bc4d837ce1ca174c3811edb4b90b393568f4e0bda5f3766374c64d0be1d21";
+      sha256 = "c8749049c243474693272795cc3706e096873f743d22be171bb373746afe8a6e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/br/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/br/thunderbird-78.3.1.tar.bz2";
       locale = "br";
       arch = "linux-i686";
-      sha256 = "bb15f981f5ae2b827951183623b9b05f9ed2e990f1085a13d604610b571438a2";
+      sha256 = "ecc9f08ef1b384d4844ea039ede864ad0f37c1cf83a75b8ee73a34b7f229e4f1";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/ca/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/ca/thunderbird-78.3.1.tar.bz2";
       locale = "ca";
       arch = "linux-i686";
-      sha256 = "9537779babc1ce1935ec83a968f4c86bdd8b07f780ab21858d2a38a2282873fa";
+      sha256 = "92c9e0bbd375c525ad5c28dca4f8bc68726477ed49d908bf479d32729fb44c0a";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/cak/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/cak/thunderbird-78.3.1.tar.bz2";
       locale = "cak";
       arch = "linux-i686";
-      sha256 = "3972d530a1074a3a2e62bb82c759df5711ac6c17d99fc82a15a70a22d81c2076";
+      sha256 = "33127a2b75dbdab2c33c8fb8a65e6bf053da6422449cb463c7cbf08fe7839d1e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/cs/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/cs/thunderbird-78.3.1.tar.bz2";
       locale = "cs";
       arch = "linux-i686";
-      sha256 = "6723db160fbef3bba26ed9278a11b62940ae969a7969064ee96880271372c9fd";
+      sha256 = "67d137a336085ffbc414d870d57152a275b082c80d240a6b9079f6573e172df0";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/cy/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/cy/thunderbird-78.3.1.tar.bz2";
       locale = "cy";
       arch = "linux-i686";
-      sha256 = "9942e8a0c9767eae94f007976895b4f4815cb1fcf37f422e6217fbb8569f98de";
+      sha256 = "18115d42cf211dc6a90881d836c9431624d54adc30a9521d6b1a1718d95a864b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/da/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/da/thunderbird-78.3.1.tar.bz2";
       locale = "da";
       arch = "linux-i686";
-      sha256 = "7b99acc1d87ed91de39ac00f067fe1c1d7911105205f071a16b13ef43485fe6e";
+      sha256 = "faea4b3a26149a036d8b44aa0709c4d04e5e917d321d13d1b00cd80b629e5627";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/de/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/de/thunderbird-78.3.1.tar.bz2";
       locale = "de";
       arch = "linux-i686";
-      sha256 = "f2f0bce89a03d00caa2087f837e3ad4ced3dc2429b1aa735be0a59d1be00dc29";
+      sha256 = "1bb244032bfefc15c6e7e2a1e564fa51cfc80c18b6501f079ae65aa5bddc269d";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/dsb/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/dsb/thunderbird-78.3.1.tar.bz2";
       locale = "dsb";
       arch = "linux-i686";
-      sha256 = "cecde5b9cf4f998090a27aa2b6e2b4277eb4d49b655c8f2ad7168b2e6029031a";
+      sha256 = "687089560ea3561b21ba7f8cef77970f467b953671e5cfe956e0c0aa3dfa72cf";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/el/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/el/thunderbird-78.3.1.tar.bz2";
       locale = "el";
       arch = "linux-i686";
-      sha256 = "d3782c3f62efad5a34eb4d8cbad7c79b8197237bbffd5c240a5201118a0e14c8";
+      sha256 = "5c8021489c7fdfea19446832b6676640134f805537474814f5a7e8d840a2e01c";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/en-CA/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/en-CA/thunderbird-78.3.1.tar.bz2";
       locale = "en-CA";
       arch = "linux-i686";
-      sha256 = "1a68fc861be0a410f9942d68fbeeeed6c4b4d22270016812d8555eaf42ac3400";
+      sha256 = "a2c9c7f94191e9883f29dd43d7bee51158287cb45e3330ee5649f6553428d6f1";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/en-GB/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/en-GB/thunderbird-78.3.1.tar.bz2";
       locale = "en-GB";
       arch = "linux-i686";
-      sha256 = "c63897c877eba45ac3fe69807504bc1952d15229cb29d7cdbb2b22f467c3aeb0";
+      sha256 = "6afea217b721756cc1ebfd7b99e86a2af239855ef1fe04d6e7fe9e00e00f787c";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/en-US/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/en-US/thunderbird-78.3.1.tar.bz2";
       locale = "en-US";
       arch = "linux-i686";
-      sha256 = "108633517e71d5c1388f96c745e42e486018fbaa4cc231dc1a691be95da0cea8";
+      sha256 = "24ae6fe44729cad965c36c8294b00831f426a815bda43bd39fb6e4ed8248a611";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/es-AR/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/es-AR/thunderbird-78.3.1.tar.bz2";
       locale = "es-AR";
       arch = "linux-i686";
-      sha256 = "019b78da554ffb83d5e7ebf513f57e70c6dd845e1fa2127df6cb35b8fa84199e";
+      sha256 = "3fd89cac92b8ae97766b56a84d0e8a16f51966cd77a8963ab92b5706cb8fafce";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/es-ES/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/es-ES/thunderbird-78.3.1.tar.bz2";
       locale = "es-ES";
       arch = "linux-i686";
-      sha256 = "1a56f90103ce912ea206ac9670027ea42e3e7c675cd9051e318613cedc0d5377";
+      sha256 = "5227c2e2624bbc0ff3ec35be01ed42579c280ccbc5b2ab195aca3a6a760bb944";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/et/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/et/thunderbird-78.3.1.tar.bz2";
       locale = "et";
       arch = "linux-i686";
-      sha256 = "3aa3d6dcc23270da0289c68df54938877a7e1c65528916886ccf1362378b19d0";
+      sha256 = "1991aa5a22f7a4f6435ed9a116cbbc1b87eccf957f1401b6f20af3ae67b1b3fd";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/eu/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/eu/thunderbird-78.3.1.tar.bz2";
       locale = "eu";
       arch = "linux-i686";
-      sha256 = "37f54a858ebc14a6044c5fa4a2f5114523764873f694a1013fe56ebebc500aef";
+      sha256 = "b9a6cdbd518ab307c646f38757bf8f2706ad51d4dd5f5193e719e112f343f021";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/fa/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/fa/thunderbird-78.3.1.tar.bz2";
       locale = "fa";
       arch = "linux-i686";
-      sha256 = "ab759709162643bdbbfa878df92232c3af15aee8692b6f105cb6e6ec6bcf657c";
+      sha256 = "49805c2c97109cc22075d08503926a57910f367010a2ff8ed9c91556ad4d419b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/fi/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/fi/thunderbird-78.3.1.tar.bz2";
       locale = "fi";
       arch = "linux-i686";
-      sha256 = "f5342f80e9350dc7afdb0a56c63641a85efd1f588ad753ced3320e0f7a1fe13c";
+      sha256 = "ce6e16cc46ee16ca9aad6154be7442dd8bdaee09e89a75c13639f1c1979dbb57";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/fr/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/fr/thunderbird-78.3.1.tar.bz2";
       locale = "fr";
       arch = "linux-i686";
-      sha256 = "fdb3b58430eb8200660dd893e1d1620d0b07dbad461ac428a23e46704b1d2fcc";
+      sha256 = "d2e4abb6fead6aeda1e8172c04ce7b809bfa8038ffaec89431791422e70b8932";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/fy-NL/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/fy-NL/thunderbird-78.3.1.tar.bz2";
       locale = "fy-NL";
       arch = "linux-i686";
-      sha256 = "ad84bbc708c96694389669d5845482604dbd6de579c4ecba975285c70fb25076";
+      sha256 = "6286b7bdee544c51137c2bdc423eb72523b20ddde3eb4bee7b4ab575aebf30fc";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/ga-IE/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/ga-IE/thunderbird-78.3.1.tar.bz2";
       locale = "ga-IE";
       arch = "linux-i686";
-      sha256 = "040808951204a96b2990242c4adac630a036654de76f040ced8052db9ff7656c";
+      sha256 = "b145a9b44cbafce2ebc22f4454ee6d4017c531918dd690598eb421822f4b0548";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/gd/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/gd/thunderbird-78.3.1.tar.bz2";
       locale = "gd";
       arch = "linux-i686";
-      sha256 = "8f5ff190ad535f2fea08458f643fc13f11368049a8a0558e46743880fcc568b0";
+      sha256 = "c0835ac49602ad6de4d37e016d40f51268bf3e43ff04a2bc1a83c5f7f7b12556";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/gl/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/gl/thunderbird-78.3.1.tar.bz2";
       locale = "gl";
       arch = "linux-i686";
-      sha256 = "3783bcb06cbaa7fb719f6fbe1a1a8cfa281fc5b589977e9a8478c3ba8d04c629";
+      sha256 = "22c5cfdfb8c64d18d10e2c839166ffbdb21b54d4bcebb51bb7bcaec21a3efdbb";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/he/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/he/thunderbird-78.3.1.tar.bz2";
       locale = "he";
       arch = "linux-i686";
-      sha256 = "32bd0c54176361e06007e8985630462575778e44a613b114b0c3a36a8a9f075f";
+      sha256 = "85f2170d4f4e20f91631a717bf78f28ac7ca45d47bb4fbfef3e56aeba291fbfc";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/hr/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/hr/thunderbird-78.3.1.tar.bz2";
       locale = "hr";
       arch = "linux-i686";
-      sha256 = "983a8a2c55a34dc72cc2539fcfa17f92d83357d54d5113add5c8e54bf5f2a925";
+      sha256 = "2aa8960e96ebbb32be8f019f30d9eca73f69aefef0989b760223569ed8e1bca6";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/hsb/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/hsb/thunderbird-78.3.1.tar.bz2";
       locale = "hsb";
       arch = "linux-i686";
-      sha256 = "ca1ec4a17990de8f4ce9a6c1596fd2f11bb711960c6abec9a75f23901c770d02";
+      sha256 = "0c1f3803399da44d1c518057f191c3a544a3a3af3e2893be44e386edd43a5ae2";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/hu/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/hu/thunderbird-78.3.1.tar.bz2";
       locale = "hu";
       arch = "linux-i686";
-      sha256 = "e6fd79d68470234ebb2bb4b59c3def913e94157ed79081de210bd4502b910778";
+      sha256 = "2f357cb86c535ec8bbe657d6987b657ed1d0257d2c94620359cab42570d35983";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/hy-AM/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/hy-AM/thunderbird-78.3.1.tar.bz2";
       locale = "hy-AM";
       arch = "linux-i686";
-      sha256 = "58218c4522ed635509e398d7918c449cc78b1354cf4290ab8d8b2cc03ee2acd9";
+      sha256 = "ab3582a00d26e83a6b01cc2daa17ab9cf9708de1e1dcf9260f827f4e3fdde100";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/id/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/id/thunderbird-78.3.1.tar.bz2";
       locale = "id";
       arch = "linux-i686";
-      sha256 = "d8c70dbb59e214878907ec174417c2333fc739c615ef6edfb9db4fbd28c0dfb2";
+      sha256 = "8d5a97914ee601a47a89dd7bbe971f95a1b5bfb4a7047feb164875daa316417d";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/is/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/is/thunderbird-78.3.1.tar.bz2";
       locale = "is";
       arch = "linux-i686";
-      sha256 = "b626a42e7f2d434d4dcac79462d39a1a94e5e2757431bac52f7c13f25a628e77";
+      sha256 = "089b7c67b70763d3e0080aba6a7d8201cd656e2c85bfe60739ad57b569b9c54a";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/it/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/it/thunderbird-78.3.1.tar.bz2";
       locale = "it";
       arch = "linux-i686";
-      sha256 = "eb948fad64a889caf8d5ce92a92805c217de3a5db8b6d098bb7505e4e1b6cc7b";
+      sha256 = "45aa6b0c5d3c00812efd815e197dc35a538002c63639d3b9857ca49f8e3e3692";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/ja/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/ja/thunderbird-78.3.1.tar.bz2";
       locale = "ja";
       arch = "linux-i686";
-      sha256 = "d2c053cead7dd6dd3c77d6b1f7d32c9561bc3a4f172853ae5a3f329755eb467b";
+      sha256 = "ea52820e216c79d015dc8715e5341ec2fdd4c7e99f772086652721488681d69b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/ka/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/ka/thunderbird-78.3.1.tar.bz2";
       locale = "ka";
       arch = "linux-i686";
-      sha256 = "b93ce14fab022013e8350a46674fd3a1d1f069927c5f18e9382eb049f6c5336d";
+      sha256 = "6fc3af0c7a5b78350714d9f8f640f71c7094cc77590038cb6e817bbc40ccd74b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/kab/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/kab/thunderbird-78.3.1.tar.bz2";
       locale = "kab";
       arch = "linux-i686";
-      sha256 = "fd410f8733cbced19e7e67bb6ad00fb4623dbbff45e0dded0955e9d19d144d35";
+      sha256 = "2b387a1fec481a3a98c0a62b3bcc06cf83c1b8504b46b89d1bec12572252db6e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/kk/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/kk/thunderbird-78.3.1.tar.bz2";
       locale = "kk";
       arch = "linux-i686";
-      sha256 = "68434c73c46a483eafe733e269e8a7444e4dc187cc75dde5d60e51135479ccae";
+      sha256 = "55f5d12ac7b5c0aee1d1d616a871f9c7ed3f5bd882acb9fd9538a3d29a0e58ee";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/ko/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/ko/thunderbird-78.3.1.tar.bz2";
       locale = "ko";
       arch = "linux-i686";
-      sha256 = "2f2654b33923e1c0fe56e190098aed6ba72e62f17c4721d770c9cbbc42525d5f";
+      sha256 = "8090cf9a8ce14dfe2dfd65b985501ab9580ca28f923377dca8a57b0529b0eb23";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/lt/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/lt/thunderbird-78.3.1.tar.bz2";
       locale = "lt";
       arch = "linux-i686";
-      sha256 = "b0e4dad1b445254e8e7e216a158331be85d14f80126d3be3299842e5776f1bb7";
+      sha256 = "17584b8859a7356022a39b14fe2ee81f5b1d37df3ef0fc9e2caeae297bff61ce";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/ms/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/ms/thunderbird-78.3.1.tar.bz2";
       locale = "ms";
       arch = "linux-i686";
-      sha256 = "be462abb580a1fff08dd481836bbbb0b975870e31d94b68f1116b8138d00290a";
+      sha256 = "0a0119c8f5f458003aec3d4b933d9f4f1c9d7dca30a25886ec11079906a327a4";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/nb-NO/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/nb-NO/thunderbird-78.3.1.tar.bz2";
       locale = "nb-NO";
       arch = "linux-i686";
-      sha256 = "aaa8f4838cb41d1760fc9aab268bea62e87fdaf1fcb574c93c9d0c80ecc00222";
+      sha256 = "d22e4ff9b10f278fa382a6e045790231fcdca2b0adfb5678d50963afce2c1cad";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/nl/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/nl/thunderbird-78.3.1.tar.bz2";
       locale = "nl";
       arch = "linux-i686";
-      sha256 = "6075322c01ddf976848d6f38fabaf3c5ab76a8f8ce81335cc5b1d4eb7f831b6f";
+      sha256 = "882d4eec92d78f61b3fac34277bef4d9f331bfafc7c80fcd4518862a4e96ea7e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/nn-NO/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/nn-NO/thunderbird-78.3.1.tar.bz2";
       locale = "nn-NO";
       arch = "linux-i686";
-      sha256 = "d8ac0a301b41959150ec6bc53f3d28ddbde7d4936acf136de0ff0191fbfed3be";
+      sha256 = "b97c95e6e483185ae010d21ce9c977ef71209363ceba56a91ebbf26e62febda6";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/pa-IN/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/pa-IN/thunderbird-78.3.1.tar.bz2";
       locale = "pa-IN";
       arch = "linux-i686";
-      sha256 = "a0b254ab8f0cb5114fa5600ad0e03603f2df9d22c80c2264f78857b57d42a5b2";
+      sha256 = "804f3ea53314ff6ea73d16a7b46f37e603161bdcd60272d7fbe1ce16a3588d62";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/pl/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/pl/thunderbird-78.3.1.tar.bz2";
       locale = "pl";
       arch = "linux-i686";
-      sha256 = "630733fd1defa6fcb8b7fab780e47d33fa24262f17b81e2a15edeff70ba79f1f";
+      sha256 = "faedc7b47d029583c3e1d2549b3f85ed37d933e545aeb5782b6c7db59cda71e1";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/pt-BR/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/pt-BR/thunderbird-78.3.1.tar.bz2";
       locale = "pt-BR";
       arch = "linux-i686";
-      sha256 = "17b709dc483f81a1b53ad3c4d12603c715c30f8577718a9e22555623abbc45d7";
+      sha256 = "4b1dfb1ff39d6200502746ffbdd1c97267c496276d6d019f27f8788be67c8dbc";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/pt-PT/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/pt-PT/thunderbird-78.3.1.tar.bz2";
       locale = "pt-PT";
       arch = "linux-i686";
-      sha256 = "3e028eafe3c2c790694a2e5d6102742f61dc0833adcf0c7c21c0dd9ff33ed8e0";
+      sha256 = "ca48dea62d3934197317e737a68ed685d60fcd21274022fbf74956e7b5767b26";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/rm/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/rm/thunderbird-78.3.1.tar.bz2";
       locale = "rm";
       arch = "linux-i686";
-      sha256 = "887f6910a03d0f479a510710ffc390d0faad8287c67c88e958214d187453637e";
+      sha256 = "2c71fcd755e02377499ee364c5777c9dd02e856de1923417fd1caa22a5fbae72";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/ro/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/ro/thunderbird-78.3.1.tar.bz2";
       locale = "ro";
       arch = "linux-i686";
-      sha256 = "a7fe5af31f241884f0b8a3781997396b18118e98b55ee298d335be263bdf533d";
+      sha256 = "0c28dd6d2345432beba854984384c7ef48eb33e93860ce601f977ba95286837e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/ru/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/ru/thunderbird-78.3.1.tar.bz2";
       locale = "ru";
       arch = "linux-i686";
-      sha256 = "68d7ca9978f743ea4e1fab5191fb3aeedcd9b448dc14ae3a9328cb61d3307ee8";
+      sha256 = "98b29b6d65f93a265a1b77a717b49445f8a51209a1bd83a160ecb51ff4217a91";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/si/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/si/thunderbird-78.3.1.tar.bz2";
       locale = "si";
       arch = "linux-i686";
-      sha256 = "88f84c3ef7f43a529d664693bd6c37b07b88121af64d7b2d8438e6fa6a8364fd";
+      sha256 = "c8b63b0fe37222493b1f35fbdd9aeedd4af9bb10585ed9ec2f2dc1e2c52eba40";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/sk/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/sk/thunderbird-78.3.1.tar.bz2";
       locale = "sk";
       arch = "linux-i686";
-      sha256 = "af9513a838b0ccef884a7cfe852acdae6bb152997ac0cce220eea1a185f04ef4";
+      sha256 = "c9d7715b8330e35ebefc386d8258c6ab00a12f14400fe01ad61037cd396b2cfa";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/sl/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/sl/thunderbird-78.3.1.tar.bz2";
       locale = "sl";
       arch = "linux-i686";
-      sha256 = "612d5ea2231e237942e56c12e8f833f39a2e0ac337965b32c49eadcb9f66dae8";
+      sha256 = "2403387bbaab64e925c2729076ea039206d8b4e6964e7aa825877074eb6ccf57";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/sq/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/sq/thunderbird-78.3.1.tar.bz2";
       locale = "sq";
       arch = "linux-i686";
-      sha256 = "5d62a217f4c91aa5cc81853ad608f963c68e6c7732fffc631aaf20b7599f353e";
+      sha256 = "a8e83d18620b057c6981a170fafcef44f0e7800168c305abeb3ed6c5a936220c";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/sr/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/sr/thunderbird-78.3.1.tar.bz2";
       locale = "sr";
       arch = "linux-i686";
-      sha256 = "31901b595a8a5ccd6d114398a796f29e37c362f1c56688dc26df3b40c85e5710";
+      sha256 = "6cfd9ddd429240f48c8f478d785b881047e262ebe6d3460f7780f57248b22da6";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/sv-SE/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/sv-SE/thunderbird-78.3.1.tar.bz2";
       locale = "sv-SE";
       arch = "linux-i686";
-      sha256 = "d8f22eac71cea9958750c7ea36002dc84b2ba6095982c068bd111b4bd68420c6";
+      sha256 = "e8db182f239050020f91b1aab23514245c04d3aab977df6215165c401c010ce0";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/th/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/th/thunderbird-78.3.1.tar.bz2";
       locale = "th";
       arch = "linux-i686";
-      sha256 = "1379d5f81865bc0650da1d593e460838a08d03672ef10fe702ca02593c8a1d77";
+      sha256 = "20d5cc43be200cc6359c56a3988f76583fb6887834bed0512125296f2c25b0f9";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/tr/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/tr/thunderbird-78.3.1.tar.bz2";
       locale = "tr";
       arch = "linux-i686";
-      sha256 = "fd58b2af0a6e2f590a44431a1eb2f8eb37e22fa3ae386cf40c7f390305694d08";
+      sha256 = "8e74feb16b9c23689fec026e88a1749bc2c78fba0cf048db0228168f93fa7d2c";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/uk/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/uk/thunderbird-78.3.1.tar.bz2";
       locale = "uk";
       arch = "linux-i686";
-      sha256 = "7a22516d75265f612c4fdd37e1adceb515137451654feba80d5061051d68fb84";
+      sha256 = "6bd6d8c2b346adf03f0a12a84cdcd68b7e3d7e4c1caa7ebf23f5ecd90b0c0513";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/uz/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/uz/thunderbird-78.3.1.tar.bz2";
       locale = "uz";
       arch = "linux-i686";
-      sha256 = "bd0027e0a6db2b4334088ea86206854cc2df5e4804e3342d2f030b8de122665e";
+      sha256 = "b227ca8402b6ba1db029a4964ca4e3a28403ce5ade7bcb6cb9157665759426aa";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/vi/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/vi/thunderbird-78.3.1.tar.bz2";
       locale = "vi";
       arch = "linux-i686";
-      sha256 = "2bb0f40007513364699b7a5b2b14559d4e6b7126bcbaab6a9c4517894004e61c";
+      sha256 = "09962111baf14ad41f6277b3f625a38458ba07fbdbf17673807f29dd347e8eac";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/zh-CN/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/zh-CN/thunderbird-78.3.1.tar.bz2";
       locale = "zh-CN";
       arch = "linux-i686";
-      sha256 = "e8fcbc19671ee573343d69eacff419655c96dff50048c8fccdeed14f713f6482";
+      sha256 = "b86d0b18a3d87dc3fd018672f3bb8fa8eb5105fc56d1c4161ce324c6babc8286";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/zh-TW/thunderbird-78.3.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.1/linux-i686/zh-TW/thunderbird-78.3.1.tar.bz2";
       locale = "zh-TW";
       arch = "linux-i686";
-      sha256 = "73593d47d96de6d38cb14ea3be88ccd703c9161dfdb17620653f2ba85ed180a5";
+      sha256 = "4e09553f18e9955b7072326b2e7f40bbb2e19f13f137742a0d9b29664f570d8a";
     }
     ];
 }
