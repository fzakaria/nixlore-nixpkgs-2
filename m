From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] thunderbird-bin: 78.2.2 -> 78.3.0
Date: Thu, 24 Sep 2020 08:29:35 +0000
Message-ID: <98628.patch.7bcff2e0429f@nixpkgs.nixlore.dev>
In-Reply-To: <98628@nixpkgs.nixlore.dev>
References: <98628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98628/commits/7bcff2e0429fea8ad8f768ac511b5c0aa60e561a
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../thunderbird-bin/release_sources.nix       | 530 +++++++++---------
 1 file changed, 265 insertions(+), 265 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
index a2ff6ce96366..2c7d1af67124 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
@@ -1,665 +1,665 @@
 {
-  version = "78.2.2";
+  version = "78.3.0";
   sources = [
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/af/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/af/thunderbird-78.3.0.tar.bz2";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "12d8b417fe101e45460b66faa04e0c99bacd454b563c96b7bd7d5b77cabb8f2c";
+      sha256 = "e8a584fc47b5a41338ca4f4938ce4ffb99b00ddc8e83b3b5baa19f778c784e2f";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/ar/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/ar/thunderbird-78.3.0.tar.bz2";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "1fa7a01cd370114ce9dc65c2d48e001d6969f953ba138fc4005329b2fce7f1fc";
+      sha256 = "7c6ca8a36571e2361f2d4a1d3c95e4061abaacaab9cc342ff095e0f7bbaad325";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/ast/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/ast/thunderbird-78.3.0.tar.bz2";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "c002ba6b4cded5b085abfad61daccad36a7936af40eacf77e4378caff42f9138";
+      sha256 = "e7b47cb0ad29611611d201441ddc45e04823bad143cda1a5a94b9832382f9130";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/be/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/be/thunderbird-78.3.0.tar.bz2";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "17021647dd58eb851f99e8f63e9d4a6ec302a7a7a1f5a0e561fe96bc63abb5f7";
+      sha256 = "26f72664c546efb17bdccd244efdf7e86690550fe165155039530ffb0d4c2aaa";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/bg/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/bg/thunderbird-78.3.0.tar.bz2";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "e813d46a0ba8dccec07a1bc5201da859a8c23b1cb9140420d902ed9f3fa6f7fd";
+      sha256 = "0e38d87d7eccc6af7f5894128b4b51418bc841802709693095ec5d7d1bb5b8a4";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/br/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/br/thunderbird-78.3.0.tar.bz2";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "0bc12e80e5923271973a3037a26a2fd2702118deba326ab98a8a9d776d25c9ca";
+      sha256 = "39fa92e9220c92016281340ba2f05cb04a62fa0ca6ed15f7e12e02ad143c1e0d";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/ca/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/ca/thunderbird-78.3.0.tar.bz2";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "f8e6abea863956613d646af01ca09f53311e325d6006a28319cb3f9932a03eaf";
+      sha256 = "80125296e56ebeaebf15e6b32724814e82e265dc7fe2394820d1880911ba82f0";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/cak/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/cak/thunderbird-78.3.0.tar.bz2";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "c7603bc86b2d86a9ceddc55a44f9a8a116ec67d1b23ea659f705ad78ecfc02e3";
+      sha256 = "fef1db95465636c18c1c8340ac66ff88caad4ea35b51111c1cb8650d9deb795a";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/cs/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/cs/thunderbird-78.3.0.tar.bz2";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "058405304cf6523cbcb1d217ebb393a66067b5cbf839d0b588930b59c828d700";
+      sha256 = "4ebc2e7d28fde8a9f6eb878406bfd981f56254008f3276cf8d17dd24e5c45a0a";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/cy/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/cy/thunderbird-78.3.0.tar.bz2";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "e6af1a50954e495bd3145513dd7b7c5b3129862cbe5aa2622229855133233e6c";
+      sha256 = "4c4cd7ef87c9e83485678bcd1075912f36ac4a38a55b0fb9eac87e387f64de7a";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/da/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/da/thunderbird-78.3.0.tar.bz2";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "39a61048e47af6d96242291581ca29d016f4b667ff373167e7de9d5629f4e4d0";
+      sha256 = "8209046080482641ce6866562c8bf89733bc008437f9cc88722f0a9653c46f0e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/de/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/de/thunderbird-78.3.0.tar.bz2";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "9ab3e2dc60662d37ab7623fafc8dc586c9baa13819c753331539879463bd6b63";
+      sha256 = "83d5532906fb8910ed177008633e073256f9a3fa8da37f0c6896c6d9a0547699";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/dsb/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/dsb/thunderbird-78.3.0.tar.bz2";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "114cd0d19683c0b8c7a5ff0d258d2cf01304eb26f4c7dc466b895c460b129e5b";
+      sha256 = "0e33d1505de3f434f6455f4c77b917fc7396652aeb1d961816bd0aa1e74a5bed";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/el/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/el/thunderbird-78.3.0.tar.bz2";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "011bb98710b5c6c371e122ada559ec010aa9b965da54bfbc73aef14681f39f97";
+      sha256 = "4a1f21553fa491acb123ad6a9e7c1c65977c92d6f6ee578dbef48b953ea56408";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/en-CA/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/en-CA/thunderbird-78.3.0.tar.bz2";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "ff39f524ffd7f455940df65c42a40c045cdae4ead311de5dae8c3d563e0e77fc";
+      sha256 = "d01635ba46605d1a2589f2bc7627b43675374928240698305e5cf7cfc8392b2b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/en-GB/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/en-GB/thunderbird-78.3.0.tar.bz2";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "ce353fc8e6e8e8d2ec1378f76879c0bebb55f867f39488fe48a1995685c85b00";
+      sha256 = "d681790c0bb5aa4e8a81d002ec6d9003877c64e026a86f613fd649f2ad42af9e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/en-US/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/en-US/thunderbird-78.3.0.tar.bz2";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "e3af4f4b1eaf21c3137047cb5190780fd51e4d27a620efeb6157ffab5ecca950";
+      sha256 = "6ccada557f18f5adb4a540423b005a91a1f33ef5a92b17fd38eaa40b2e7197e0";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/es-AR/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/es-AR/thunderbird-78.3.0.tar.bz2";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "30ba14c91750200fc8f4bb8c031fc7b9ecd3efc2d658d9debcafbe8f4b44ad22";
+      sha256 = "51fbb813a209631769b1835773ee656a61a62c64f11357edd36ef2edc4b3758d";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/es-ES/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/es-ES/thunderbird-78.3.0.tar.bz2";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "0e3d5f0a0f6f505b52d958cf34f26ea98e716516a7f06664aa3806fb1ade55db";
+      sha256 = "fa15cbe049dabaec8567234329d1c24bef726d6e8c09ebc33f19cfad157f5953";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/et/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/et/thunderbird-78.3.0.tar.bz2";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "32acee8023857d5ed54ceb72acb0f5a621ce1884ecf114760f670a3166e7eea9";
+      sha256 = "69bd8968d9d9cc9203263091c26955df9bab6682867f6c2da2ce95614a231054";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/eu/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/eu/thunderbird-78.3.0.tar.bz2";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "8827e24c546ccf27c8a02e61794675e675c475a833621840152bc840964bce56";
+      sha256 = "ecd39147ecd5271a4d6b48cfff46cc1434992359b68b63e9bb0a32fd20b1959f";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/fa/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/fa/thunderbird-78.3.0.tar.bz2";
       locale = "fa";
       arch = "linux-x86_64";
-      sha256 = "9b072f89cc4288443eb986cb6798d35e08ff003c73d0bbf54a2ccdfea1866d17";
+      sha256 = "46dbd0ec795e63ba32a7a3d10a40fda43276c8c11a202d1688202cdf152f5862";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/fi/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/fi/thunderbird-78.3.0.tar.bz2";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "9ba017f70955a1aa9c8ff2c94653be569ff0dcdd4784e8ea21e425e5e29140f7";
+      sha256 = "88d502d3c96129f1ae092bbe40bdfd880fdc84c4bed593d027f904dbdb5cfec7";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/fr/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/fr/thunderbird-78.3.0.tar.bz2";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "7eea9eb22bd47467740e1fa22977dcddd326ca7e9ad7adc8cf7964b9db5da6ce";
+      sha256 = "41074accb08f723accd88296f417ca9139eb338090ededf976e75f29b2433944";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/fy-NL/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/fy-NL/thunderbird-78.3.0.tar.bz2";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "c0987516569372c9f98d5c8b6b90ad9a1468c4ed8a4b543130a023c25affbeb1";
+      sha256 = "549182c4123fb95ef526c21badf7f5229afa14b9b48159ab7769cd615a4cd5d5";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/ga-IE/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/ga-IE/thunderbird-78.3.0.tar.bz2";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "344122ad4b549ce1610ce409e7f3ef2ab0144abb3c5ef1fe98a3e499ed292441";
+      sha256 = "44e1144d9ece9328c74c7e8cabfb3660b004aee542d996e5ec1ad4404617371e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/gd/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/gd/thunderbird-78.3.0.tar.bz2";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "7dc155a4a6bbf1b92822e23a7454e6021a3aa29b807bf9fb16327ecfb627b68f";
+      sha256 = "a66ddc5474f2fd3857d83633972f6ad33cc23a4e371adb3de1ac063287f97e30";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/gl/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/gl/thunderbird-78.3.0.tar.bz2";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "c99e642618e273f96ef102bafd61c8bd10b626c3ee2d7072c1bb4264a9653fd1";
+      sha256 = "efe1bc2ab7a513f7ac4f41a5d963fdd2ecdc9fb7afa2a6f792efad46423cbf59";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/he/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/he/thunderbird-78.3.0.tar.bz2";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "bbf0acf24c1f8e14833b801512b57d80cf5a07662cbfec841a6b7fa3de6facfb";
+      sha256 = "df24d7d466c2ba2bd750ad5c55f9ce8c5ea5ce845a2f7040492a847dad4153e0";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/hr/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/hr/thunderbird-78.3.0.tar.bz2";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "22237f9fa29556853af1d70343d6087f11b677a3648f521e215ffddf0a583407";
+      sha256 = "32fa27101058422448b0d1d154611e71fd96df76ea19ac224ee57cb908409ca7";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/hsb/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/hsb/thunderbird-78.3.0.tar.bz2";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "2ed485f1cf5e431cfa561bd266624fdf7e14c725e36fa89f653f71a4a1249eda";
+      sha256 = "ac2f378b764687e6eee65ffa3c6492cde6252811bccf91a41e9cc11110477593";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/hu/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/hu/thunderbird-78.3.0.tar.bz2";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "8e3b4ad2fdbdd5f84be3a8c77e8c0f4ce09449190eb0d54fe693f5a619d27562";
+      sha256 = "f53e70dc6080c60928419a4035052afec7a1a9c68d43ca34fb42ee9efc0078bf";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/hy-AM/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/hy-AM/thunderbird-78.3.0.tar.bz2";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "bdd7a97b027d30804b60d86559b15b0bfde2f688bc166677d3762887020e2a1b";
+      sha256 = "77a12d688294fc852a5edaafed5936475b25ed546cbbc4bc9cd36f3ec6ce7506";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/id/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/id/thunderbird-78.3.0.tar.bz2";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "259e8fd126c426d8c5bb7c120ccfe28d41183551f41d49f20767e98f8f28d728";
+      sha256 = "d2792ba2dc2735c97a3180af031a7da43cd16cbe5c256552c6d840b7afa2a136";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/is/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/is/thunderbird-78.3.0.tar.bz2";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "1c74ec8e38bad9396faac387321608efb3463f539a91782db620ca73dfb26efd";
+      sha256 = "92cdf6bfeb024e225efff05f555baf3013031496f565dd7ef658fdf9a3e7e230";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/it/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/it/thunderbird-78.3.0.tar.bz2";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "659fca198575c52c5d90de4456368ea995b2e0dbf7dcb7578e310457142a2421";
+      sha256 = "47e9be8bd47567b78965438a3eaffc7350fd3ab6ba1a126973e0f53d92adb57f";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/ja/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/ja/thunderbird-78.3.0.tar.bz2";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "b9464e9364241e94f4e40286f1b0ffdbeb392d9986b9a9cb18c41f5b96baac6c";
+      sha256 = "cbee18ab111ccf3b227ef91c38abed053f1e04bb29d263becb1864cdb4660c9c";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/ka/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/ka/thunderbird-78.3.0.tar.bz2";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "7c73eb7efdca2e7648383c25ec3d0e2a4250b87908c9644e220eb16e1f5a0219";
+      sha256 = "6956a89db0e0148deb82e1d550ecfc270ebf7a3856776c9c8b3bff889b0ef624";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/kab/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/kab/thunderbird-78.3.0.tar.bz2";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "d4d44ccb61058423ed42767d519215bd169dd022d8aa460df7622091522300dc";
+      sha256 = "37e011a3103adafe9a89883ba02d5aa91962b4449be9918f79a8dd75bed4c404";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/kk/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/kk/thunderbird-78.3.0.tar.bz2";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "3b8af8f7eed6da665baf1ed477d5f5f1b797baf8c63f3af6ecdc257d66e446e2";
+      sha256 = "4ac58a7e5acf773d0184aab3b32bf9e93e917d8fc0edbcae3fa1811d10b27cd4";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/ko/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/ko/thunderbird-78.3.0.tar.bz2";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "4129db882fde4040e1e87b4aa724b055dadeee98c46e201d24e9f485f3c2b31a";
+      sha256 = "a44e7fbc5914d6fb990a7cc248f395d5517df8f2878fee4d7c9488eee5b8e64d";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/lt/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/lt/thunderbird-78.3.0.tar.bz2";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "fb1d9fc89edbe4434ecfe18d7ccdeb33c4ced3ad5adb1853baf5b115a784a120";
+      sha256 = "2f6c29fb552d3b577d77c14771bda5a99738d98659565fcca31694f85729319b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/ms/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/ms/thunderbird-78.3.0.tar.bz2";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "b6498d8ba9fbf63cd61cc968f375b0ecc50e3fadff993fa5070a249b679855da";
+      sha256 = "8d95f02c8cdcc093de64cc602f3a4e43be467c0ad2d72065e0672c0f9395c3a8";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/nb-NO/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/nb-NO/thunderbird-78.3.0.tar.bz2";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "1d931fad5ca59c3eb29cb8155cbb15a578de28b365cb680e6aab3dc51274078b";
+      sha256 = "e2b7fc129209f62a8c6147ce14bc84f54c362e149ca9dd4b6595b8bbb7f5f311";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/nl/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/nl/thunderbird-78.3.0.tar.bz2";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "1378867782f5e0b9cb9efbcc78e5ce9c28d89baca0f353a027fc6878cbb6de58";
+      sha256 = "3b2afba6b6841e09dc4db7af70e8fdaf7ccb820ec46e802911fc4b10dcd400b1";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/nn-NO/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/nn-NO/thunderbird-78.3.0.tar.bz2";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "bbe5f3cc81eac55401ac4a3a2498906077b1e831d369f7f40a4ddca4dfc146bc";
+      sha256 = "458fe7cf30621a83d950698a49ac937a14044af2f2ee5704926c0164cd5cc4bf";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/pa-IN/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/pa-IN/thunderbird-78.3.0.tar.bz2";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "ea617550d8e2aa0b99d81ec8e39c587194a0b7978b3444261caf12fcc7a5b172";
+      sha256 = "dba25eb862e80db5708334bea62e795511f0b769c0fafb0f48804f06ce835067";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/pl/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/pl/thunderbird-78.3.0.tar.bz2";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "84b15d310cb1fb7217f21891ee24654b13effa4f004315811d3bb221a8fc54c7";
+      sha256 = "b33eafd9ad827bb8b99c127dfcdd18c4c7063b672d06a2c04034f79c0453b062";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/pt-BR/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/pt-BR/thunderbird-78.3.0.tar.bz2";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "2e5682b09d8c6f6d260dd47b2ac7ab0f710103b0b28755c58375ccb132aea464";
+      sha256 = "3f0ad3c5f476c3c4fc284bf52cfca1bc8c9fefb3b0fb57a62bf0ead44e97f6a4";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/pt-PT/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/pt-PT/thunderbird-78.3.0.tar.bz2";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "8a7f90d4ce1b9bdc2d117fabd19fd4f6ca362b89138c5470f7d76f7ec456df54";
+      sha256 = "e00156246b5b370f21fa5c6c6f76a4f3f24450216deca01afb132a88a7685f31";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/rm/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/rm/thunderbird-78.3.0.tar.bz2";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "c5a04ab8644dea990c938ab462eb8610471de524f78e09a2293ee9c79260339a";
+      sha256 = "7645eec7772e33e14a11516493a54079923c459b25f327fef1d6056df12e041a";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/ro/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/ro/thunderbird-78.3.0.tar.bz2";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "84b555842d0502dffa99e388bcc6d90355ac4731b66876c279c84c8735a78fd9";
+      sha256 = "e63bd8695f12187af15089fdb367ac960ec5381d558a65508402680f20972271";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/ru/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/ru/thunderbird-78.3.0.tar.bz2";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "d5bdde6bd4e155d78ef4fbc91718468406afc3888a80ab751647163aa087bef5";
+      sha256 = "44944b2ae9838c49710a0b46411adf5ce39b25e1806c3e35de9fa631d79ea896";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/si/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/si/thunderbird-78.3.0.tar.bz2";
       locale = "si";
       arch = "linux-x86_64";
-      sha256 = "0311422b20df0b1081e889aa6301bb8930accd1c5b9b2e0e9850f4565f0ac5c3";
+      sha256 = "7efd1c975f9b5dd84b2d18063df27a49ff483bbd9d6936c145c0fcf01ac8c14d";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/sk/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/sk/thunderbird-78.3.0.tar.bz2";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "b91e58219d46ab7770958ec34a54323b5f7af0cf2548be93de786b76fa92db45";
+      sha256 = "1712840259b63c154a559bd579ffe149ee6320aa18cb1498275c5b5931028546";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/sl/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/sl/thunderbird-78.3.0.tar.bz2";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "e993d4c974b00452696dc68037537e18c550c3b6a634cc2da3cd28014594934f";
+      sha256 = "2b386674b7d0921d86bf1d4fe6e069464a47163dc9f64ac4ee781593a3956daa";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/sq/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/sq/thunderbird-78.3.0.tar.bz2";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "6b18bc35ad9127b6fb149aa71b7e93b556506820e661ddd3a1b9ab298c56ae14";
+      sha256 = "fe4b55008a142aa45994d6c02778635e02cf65489a9c64e41c6f1ff44b2fe9b5";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/sr/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/sr/thunderbird-78.3.0.tar.bz2";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "8fee447a4212f399645923c35de17d882a815adb81bd0b11f9fb1869b5dfaf39";
+      sha256 = "486f90acae8688e5a4a7d60d84e7057bb6bb8af7d6d3715eb0940de0a951f9f0";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/sv-SE/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/sv-SE/thunderbird-78.3.0.tar.bz2";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "2500816667416a3e4af77098451b98b3e975a1f30e3f393c4e8ebf36ca7495bf";
+      sha256 = "ee22d473baca639747ec4ecb05fa42937f6997c59e592b814bdbd4505c4b1be1";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/th/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/th/thunderbird-78.3.0.tar.bz2";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "b035f9424db935281a57a181ac1116e8fa137c27a31b9bfb515bb3fef4ca4c0e";
+      sha256 = "31177d48dda461f8a0112cb62d157c9b49bca873f131a56af4940dab2fd1e514";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/tr/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/tr/thunderbird-78.3.0.tar.bz2";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "c1cd6f9a2ebe163b8de18d26ecef4fe4beafe8e7212365c2aa71bba3b9fe0967";
+      sha256 = "44bcd37c83bcb7105da60988b5b83cdfcf6b95db077226d4010e55c0944416af";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/uk/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/uk/thunderbird-78.3.0.tar.bz2";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "de843a0f9c09bc9d37b5d1bb1925075b80efdbe678f5009cd237cb91bc423b55";
+      sha256 = "09e204a10698ae3626f459415ce5373cb69c8acdfeb89a6a585ba14a2db084ae";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/uz/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/uz/thunderbird-78.3.0.tar.bz2";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "770bfd792effc548a619deeb0385f9c8cf6475d1233ce79e83028cfed8e41859";
+      sha256 = "5cdd367adf77562e6515d81280511f777d71d24c1e5056e39a7e0aee68560ada";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/vi/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/vi/thunderbird-78.3.0.tar.bz2";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "8183106b59c8999dc3054ead72dad3a14eabe3827ce3211278a35b20656efd62";
+      sha256 = "6e898a570d1fab1154e9cc64938245e57fbda54c9a31a89206fb383171372ee5";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/zh-CN/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/zh-CN/thunderbird-78.3.0.tar.bz2";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "c35ec93bd0e24f2cafb6948546a46ccde62677e6f73e2afa1e378ed040582544";
+      sha256 = "4da17de56b806ab6e76c01c58af87dcdfaf7215175c33af191a232875b4b2ed2";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-x86_64/zh-TW/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-x86_64/zh-TW/thunderbird-78.3.0.tar.bz2";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "444861cc1fa351dce587725d67eec87eecb56a581ce94f812ccd4dbc4ae198bb";
+      sha256 = "fba53ae0f767231c9e6bb567af6abe638366514edeeabbeefe087a1a3f37b31a";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/af/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/af/thunderbird-78.3.0.tar.bz2";
       locale = "af";
       arch = "linux-i686";
-      sha256 = "05eb2e50d4129c39eb28e22f7b3922868d87d310261b765a4a2c721c4ed7c04a";
+      sha256 = "6571f52bd52c84c24f023805cf6c8101102e6369b79e0b89602b0f80f8dff389";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/ar/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/ar/thunderbird-78.3.0.tar.bz2";
       locale = "ar";
       arch = "linux-i686";
-      sha256 = "264e3f57fed68ced27fb89bf8a1e5b715c465fc70a6fbaf8f161e69f80f46c68";
+      sha256 = "ce2dac8ddda048faebb59a697af3041e0cdaf1acba3eb9eadf5d68fe68a87c4c";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/ast/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/ast/thunderbird-78.3.0.tar.bz2";
       locale = "ast";
       arch = "linux-i686";
-      sha256 = "5bfbefd9be834682cc144c063f6bffd56a09d2ea7ec9e83f78f0e984350a4006";
+      sha256 = "a75d47202663cf2be5266a5628dba37f377d360edd9f16c83681bf927a4a5271";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/be/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/be/thunderbird-78.3.0.tar.bz2";
       locale = "be";
       arch = "linux-i686";
-      sha256 = "fa1b7c0432320aa293f89529f23321066e2c4e0e474313d267650bba8b39ed90";
+      sha256 = "2e001d467e265ed45e1edd2ca7be727c9519ab573be17bab30f9fe8e9e22f922";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/bg/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/bg/thunderbird-78.3.0.tar.bz2";
       locale = "bg";
       arch = "linux-i686";
-      sha256 = "1d3f1a298d6ebda804e0aa2a9ad5491c0211dae96ec96e16a8816e5d3e202f63";
+      sha256 = "831bc4d837ce1ca174c3811edb4b90b393568f4e0bda5f3766374c64d0be1d21";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/br/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/br/thunderbird-78.3.0.tar.bz2";
       locale = "br";
       arch = "linux-i686";
-      sha256 = "d7f71155d8696d9c17c4cb0e66b987652815761137578819fb4a137c32170347";
+      sha256 = "bb15f981f5ae2b827951183623b9b05f9ed2e990f1085a13d604610b571438a2";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/ca/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/ca/thunderbird-78.3.0.tar.bz2";
       locale = "ca";
       arch = "linux-i686";
-      sha256 = "44e651bcd4010a00212ea3e295cc6e3e6e7de9e118078d5631c59158a132126c";
+      sha256 = "9537779babc1ce1935ec83a968f4c86bdd8b07f780ab21858d2a38a2282873fa";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/cak/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/cak/thunderbird-78.3.0.tar.bz2";
       locale = "cak";
       arch = "linux-i686";
-      sha256 = "8f7849d17ae9a0d7f1b85b128a542d092c49b2b552369ce7de70ed108e4dc07e";
+      sha256 = "3972d530a1074a3a2e62bb82c759df5711ac6c17d99fc82a15a70a22d81c2076";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/cs/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/cs/thunderbird-78.3.0.tar.bz2";
       locale = "cs";
       arch = "linux-i686";
-      sha256 = "0426981c8c381227ec2dd19b59cc2c3a62b91f26541dbb8e57bc97b8f4cf3578";
+      sha256 = "6723db160fbef3bba26ed9278a11b62940ae969a7969064ee96880271372c9fd";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/cy/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/cy/thunderbird-78.3.0.tar.bz2";
       locale = "cy";
       arch = "linux-i686";
-      sha256 = "12629cfeafc74a979a621c0c8f4ebee0aa6f35dfd6fbda8a59f26e0a63311c17";
+      sha256 = "9942e8a0c9767eae94f007976895b4f4815cb1fcf37f422e6217fbb8569f98de";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/da/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/da/thunderbird-78.3.0.tar.bz2";
       locale = "da";
       arch = "linux-i686";
-      sha256 = "b280271248e99a68c2d38293275fb7ee5631bd96e7a2f67c96c60280e5148f13";
+      sha256 = "7b99acc1d87ed91de39ac00f067fe1c1d7911105205f071a16b13ef43485fe6e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/de/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/de/thunderbird-78.3.0.tar.bz2";
       locale = "de";
       arch = "linux-i686";
-      sha256 = "1caeeaa0b096378b3cab2e41d832a5c60da4e0a3cf9f84230bfe65edde106536";
+      sha256 = "f2f0bce89a03d00caa2087f837e3ad4ced3dc2429b1aa735be0a59d1be00dc29";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/dsb/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/dsb/thunderbird-78.3.0.tar.bz2";
       locale = "dsb";
       arch = "linux-i686";
-      sha256 = "d1822f534ee3d2e95cc412a7f51eabcdf3f56955650da8806f4acd5e48d19d83";
+      sha256 = "cecde5b9cf4f998090a27aa2b6e2b4277eb4d49b655c8f2ad7168b2e6029031a";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/el/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/el/thunderbird-78.3.0.tar.bz2";
       locale = "el";
       arch = "linux-i686";
-      sha256 = "7ec20a9b566728041394245ef5875be10b70fd04a58419fdf2150168aa86abad";
+      sha256 = "d3782c3f62efad5a34eb4d8cbad7c79b8197237bbffd5c240a5201118a0e14c8";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/en-CA/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/en-CA/thunderbird-78.3.0.tar.bz2";
       locale = "en-CA";
       arch = "linux-i686";
-      sha256 = "62f31fd438ec2e33d5a1d72c57769cea3323d318ed8ad82ebf01050f4ca84fa2";
+      sha256 = "1a68fc861be0a410f9942d68fbeeeed6c4b4d22270016812d8555eaf42ac3400";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/en-GB/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/en-GB/thunderbird-78.3.0.tar.bz2";
       locale = "en-GB";
       arch = "linux-i686";
-      sha256 = "e857efaa39cd409de86be87934896ecdf82d4e74dd615022995f708d18119a9c";
+      sha256 = "c63897c877eba45ac3fe69807504bc1952d15229cb29d7cdbb2b22f467c3aeb0";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/en-US/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/en-US/thunderbird-78.3.0.tar.bz2";
       locale = "en-US";
       arch = "linux-i686";
-      sha256 = "54589215c44e291a11e2cb2b2a3de682d4c48367fa8bdac59035b550a07551b6";
+      sha256 = "108633517e71d5c1388f96c745e42e486018fbaa4cc231dc1a691be95da0cea8";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/es-AR/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/es-AR/thunderbird-78.3.0.tar.bz2";
       locale = "es-AR";
       arch = "linux-i686";
-      sha256 = "b4075d697d141aa13cbcefce1e7082752588d2fc3ba00074550d6e8c1156c5d1";
+      sha256 = "019b78da554ffb83d5e7ebf513f57e70c6dd845e1fa2127df6cb35b8fa84199e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/es-ES/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/es-ES/thunderbird-78.3.0.tar.bz2";
       locale = "es-ES";
       arch = "linux-i686";
-      sha256 = "7d5f59720037153e0fbf059b0b8aea0dbb5dd20f616deea7744de87ab183023d";
+      sha256 = "1a56f90103ce912ea206ac9670027ea42e3e7c675cd9051e318613cedc0d5377";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/et/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/et/thunderbird-78.3.0.tar.bz2";
       locale = "et";
       arch = "linux-i686";
-      sha256 = "9c999d231cb404fcaf3614483e6c74801cd52f9c2ba7988cab50e1d690bc3551";
+      sha256 = "3aa3d6dcc23270da0289c68df54938877a7e1c65528916886ccf1362378b19d0";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/eu/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/eu/thunderbird-78.3.0.tar.bz2";
       locale = "eu";
       arch = "linux-i686";
-      sha256 = "79a74421f364e5d9a5db182d54058eb6c243418a1960b4a653f554584ecd05da";
+      sha256 = "37f54a858ebc14a6044c5fa4a2f5114523764873f694a1013fe56ebebc500aef";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/fa/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/fa/thunderbird-78.3.0.tar.bz2";
       locale = "fa";
       arch = "linux-i686";
-      sha256 = "db6835853ceb2f597330c9e65c09df48ac308ab01d7320006b9943e3a10b471e";
+      sha256 = "ab759709162643bdbbfa878df92232c3af15aee8692b6f105cb6e6ec6bcf657c";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/fi/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/fi/thunderbird-78.3.0.tar.bz2";
       locale = "fi";
       arch = "linux-i686";
-      sha256 = "e96ea32da9cfd941b037d0a6bf95d4a293be6f3f9800e4008c62088f06bdcf6b";
+      sha256 = "f5342f80e9350dc7afdb0a56c63641a85efd1f588ad753ced3320e0f7a1fe13c";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/fr/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/fr/thunderbird-78.3.0.tar.bz2";
       locale = "fr";
       arch = "linux-i686";
-      sha256 = "dd6dacbffa7968596666615f52cac80e776f75b4e1943e218856ab80f902f950";
+      sha256 = "fdb3b58430eb8200660dd893e1d1620d0b07dbad461ac428a23e46704b1d2fcc";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/fy-NL/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/fy-NL/thunderbird-78.3.0.tar.bz2";
       locale = "fy-NL";
       arch = "linux-i686";
-      sha256 = "ed009214b863fa44048514870f835682944df010fcd5e1e1c149ec544fbfdaa8";
+      sha256 = "ad84bbc708c96694389669d5845482604dbd6de579c4ecba975285c70fb25076";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/ga-IE/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/ga-IE/thunderbird-78.3.0.tar.bz2";
       locale = "ga-IE";
       arch = "linux-i686";
-      sha256 = "fad826ef9820facc37bbd278c2bed11802f6b44b70416c803dc6b8fe50220c6b";
+      sha256 = "040808951204a96b2990242c4adac630a036654de76f040ced8052db9ff7656c";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/gd/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/gd/thunderbird-78.3.0.tar.bz2";
       locale = "gd";
       arch = "linux-i686";
-      sha256 = "cccfdd4c3170969ca3f47c0a8398a257650fae0c64ecc375ab044eef969bfa8f";
+      sha256 = "8f5ff190ad535f2fea08458f643fc13f11368049a8a0558e46743880fcc568b0";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/gl/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/gl/thunderbird-78.3.0.tar.bz2";
       locale = "gl";
       arch = "linux-i686";
-      sha256 = "dd40efa2751705b0f023a98c01b030c04eb6101fe43062b3607421b1efc462aa";
+      sha256 = "3783bcb06cbaa7fb719f6fbe1a1a8cfa281fc5b589977e9a8478c3ba8d04c629";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/he/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/he/thunderbird-78.3.0.tar.bz2";
       locale = "he";
       arch = "linux-i686";
-      sha256 = "ff94efe5cd1fae04401d3d6fe364c309c24424c54b0e3787ad080ee1f468443e";
+      sha256 = "32bd0c54176361e06007e8985630462575778e44a613b114b0c3a36a8a9f075f";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/hr/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/hr/thunderbird-78.3.0.tar.bz2";
       locale = "hr";
       arch = "linux-i686";
-      sha256 = "4109b3a8da687d2c4b8e9f6539f40e51475b43243ff1fcb19b78b5d6f6d7594d";
+      sha256 = "983a8a2c55a34dc72cc2539fcfa17f92d83357d54d5113add5c8e54bf5f2a925";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/hsb/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/hsb/thunderbird-78.3.0.tar.bz2";
       locale = "hsb";
       arch = "linux-i686";
-      sha256 = "58fd8901df13d7f7fed552326553ce632d36d07f1a0eed63f1e8b671cf519e5e";
+      sha256 = "ca1ec4a17990de8f4ce9a6c1596fd2f11bb711960c6abec9a75f23901c770d02";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/hu/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/hu/thunderbird-78.3.0.tar.bz2";
       locale = "hu";
       arch = "linux-i686";
-      sha256 = "5145b3b137f6a905721a0cafe7b574b66f70891e75187fa082b852b67e195f03";
+      sha256 = "e6fd79d68470234ebb2bb4b59c3def913e94157ed79081de210bd4502b910778";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/hy-AM/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/hy-AM/thunderbird-78.3.0.tar.bz2";
       locale = "hy-AM";
       arch = "linux-i686";
-      sha256 = "7c1e163a78dc5a0791a4a5a730a3ec9d58f24619f5274ce4d4b0197ca4936e5c";
+      sha256 = "58218c4522ed635509e398d7918c449cc78b1354cf4290ab8d8b2cc03ee2acd9";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/id/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/id/thunderbird-78.3.0.tar.bz2";
       locale = "id";
       arch = "linux-i686";
-      sha256 = "57254afb187662b15338b0133afa378432c9018af4d843ea2f81c1ab40ab4940";
+      sha256 = "d8c70dbb59e214878907ec174417c2333fc739c615ef6edfb9db4fbd28c0dfb2";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/is/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/is/thunderbird-78.3.0.tar.bz2";
       locale = "is";
       arch = "linux-i686";
-      sha256 = "ca0066237afa76925d294eb714bceeb7aaed0a512b9320ace604fcbe2d443f2c";
+      sha256 = "b626a42e7f2d434d4dcac79462d39a1a94e5e2757431bac52f7c13f25a628e77";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/it/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/it/thunderbird-78.3.0.tar.bz2";
       locale = "it";
       arch = "linux-i686";
-      sha256 = "5c29da94a9408220824f4ab11a0f4e46bfa38230eaf1fef266372620ad9c4220";
+      sha256 = "eb948fad64a889caf8d5ce92a92805c217de3a5db8b6d098bb7505e4e1b6cc7b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/ja/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/ja/thunderbird-78.3.0.tar.bz2";
       locale = "ja";
       arch = "linux-i686";
-      sha256 = "ab4685eae09e25018ab2a227d13642a47a0c0e8e6258975967449754bc16697a";
+      sha256 = "d2c053cead7dd6dd3c77d6b1f7d32c9561bc3a4f172853ae5a3f329755eb467b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/ka/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/ka/thunderbird-78.3.0.tar.bz2";
       locale = "ka";
       arch = "linux-i686";
-      sha256 = "152394685517d4e3e2ddb39ac6e297d14b4ead115ead325175797bf85d88bedd";
+      sha256 = "b93ce14fab022013e8350a46674fd3a1d1f069927c5f18e9382eb049f6c5336d";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/kab/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/kab/thunderbird-78.3.0.tar.bz2";
       locale = "kab";
       arch = "linux-i686";
-      sha256 = "2f3e1b7db83247add30da0372d1c1c125231e689b5005ed5a06359a02aed4180";
+      sha256 = "fd410f8733cbced19e7e67bb6ad00fb4623dbbff45e0dded0955e9d19d144d35";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/kk/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/kk/thunderbird-78.3.0.tar.bz2";
       locale = "kk";
       arch = "linux-i686";
-      sha256 = "d0d2caffb144d6f64cd73780267cea99dc54f4ae63a0fbcb5a86fc917674d0c8";
+      sha256 = "68434c73c46a483eafe733e269e8a7444e4dc187cc75dde5d60e51135479ccae";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/ko/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/ko/thunderbird-78.3.0.tar.bz2";
       locale = "ko";
       arch = "linux-i686";
-      sha256 = "f42bda1eb1f4a422d4f60345c7e6cda1b7bc57ac3d0899ab32fac16b394e4953";
+      sha256 = "2f2654b33923e1c0fe56e190098aed6ba72e62f17c4721d770c9cbbc42525d5f";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/lt/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/lt/thunderbird-78.3.0.tar.bz2";
       locale = "lt";
       arch = "linux-i686";
-      sha256 = "da55137e808a9c64cd6534afe8579b9077b3cfaccce918fca34f07ae2d74e6d8";
+      sha256 = "b0e4dad1b445254e8e7e216a158331be85d14f80126d3be3299842e5776f1bb7";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/ms/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/ms/thunderbird-78.3.0.tar.bz2";
       locale = "ms";
       arch = "linux-i686";
-      sha256 = "65a44f52ae326b7ad777f4e66d29825f3cb7aae5e18e2c645b5889d664889f2e";
+      sha256 = "be462abb580a1fff08dd481836bbbb0b975870e31d94b68f1116b8138d00290a";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/nb-NO/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/nb-NO/thunderbird-78.3.0.tar.bz2";
       locale = "nb-NO";
       arch = "linux-i686";
-      sha256 = "6d3abd2b862d3fb1e0285eb6851388a079c129d3132865eb424191f8064798c9";
+      sha256 = "aaa8f4838cb41d1760fc9aab268bea62e87fdaf1fcb574c93c9d0c80ecc00222";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/nl/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/nl/thunderbird-78.3.0.tar.bz2";
       locale = "nl";
       arch = "linux-i686";
-      sha256 = "90f78511b8ecee01c8e441c4c18cb1b40f7f9e2de0350be365dc317d8c06415f";
+      sha256 = "6075322c01ddf976848d6f38fabaf3c5ab76a8f8ce81335cc5b1d4eb7f831b6f";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/nn-NO/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/nn-NO/thunderbird-78.3.0.tar.bz2";
       locale = "nn-NO";
       arch = "linux-i686";
-      sha256 = "2ec0103d3a89c3a57731542bd82e28e0da0b54c62ee0ab7755e395d991dfa5c5";
+      sha256 = "d8ac0a301b41959150ec6bc53f3d28ddbde7d4936acf136de0ff0191fbfed3be";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/pa-IN/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/pa-IN/thunderbird-78.3.0.tar.bz2";
       locale = "pa-IN";
       arch = "linux-i686";
-      sha256 = "d169f161bdb32a2ce6e25df9d5a643de9ac4e1345dc90cf1a54560b12bfb03ae";
+      sha256 = "a0b254ab8f0cb5114fa5600ad0e03603f2df9d22c80c2264f78857b57d42a5b2";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/pl/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/pl/thunderbird-78.3.0.tar.bz2";
       locale = "pl";
       arch = "linux-i686";
-      sha256 = "5e7fbd12291d16f98f996eb0d3660902c9cddf9849e7082a1963b73afe0e4ec2";
+      sha256 = "630733fd1defa6fcb8b7fab780e47d33fa24262f17b81e2a15edeff70ba79f1f";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/pt-BR/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/pt-BR/thunderbird-78.3.0.tar.bz2";
       locale = "pt-BR";
       arch = "linux-i686";
-      sha256 = "eed9d4a6378496dac0fefdf70f3c2f98d56c4daa1300bc041a3974d03303a0f6";
+      sha256 = "17b709dc483f81a1b53ad3c4d12603c715c30f8577718a9e22555623abbc45d7";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/pt-PT/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/pt-PT/thunderbird-78.3.0.tar.bz2";
       locale = "pt-PT";
       arch = "linux-i686";
-      sha256 = "7fef461f1a2b0239c2825a9fdd2dc5237b5b5b0cffa0c9675451449a9e69372c";
+      sha256 = "3e028eafe3c2c790694a2e5d6102742f61dc0833adcf0c7c21c0dd9ff33ed8e0";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/rm/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/rm/thunderbird-78.3.0.tar.bz2";
       locale = "rm";
       arch = "linux-i686";
-      sha256 = "f3cf46324d1f1e5ab7e858fb3f203ac6762ba98986f510486146fb745535123e";
+      sha256 = "887f6910a03d0f479a510710ffc390d0faad8287c67c88e958214d187453637e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/ro/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/ro/thunderbird-78.3.0.tar.bz2";
       locale = "ro";
       arch = "linux-i686";
-      sha256 = "921285ad32ed408229b07d34d358cc6dd78bc519cb60370fff01525a7cb0e96e";
+      sha256 = "a7fe5af31f241884f0b8a3781997396b18118e98b55ee298d335be263bdf533d";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/ru/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/ru/thunderbird-78.3.0.tar.bz2";
       locale = "ru";
       arch = "linux-i686";
-      sha256 = "37f28db57fc4d101df92ff5f2ca1ed800de35ecc6b3b00480bc8ee67805f47d0";
+      sha256 = "68d7ca9978f743ea4e1fab5191fb3aeedcd9b448dc14ae3a9328cb61d3307ee8";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/si/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/si/thunderbird-78.3.0.tar.bz2";
       locale = "si";
       arch = "linux-i686";
-      sha256 = "96d2ff616eae7bba706bd3af8fa5de0dc2444c0b57b612775e61b0e23007404c";
+      sha256 = "88f84c3ef7f43a529d664693bd6c37b07b88121af64d7b2d8438e6fa6a8364fd";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/sk/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/sk/thunderbird-78.3.0.tar.bz2";
       locale = "sk";
       arch = "linux-i686";
-      sha256 = "5f3ba3d2bcf1437373df7553dd4296511ea4845b87e0c02e7714f9838cadf281";
+      sha256 = "af9513a838b0ccef884a7cfe852acdae6bb152997ac0cce220eea1a185f04ef4";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/sl/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/sl/thunderbird-78.3.0.tar.bz2";
       locale = "sl";
       arch = "linux-i686";
-      sha256 = "f00c798638bc88a107f4ebb0feb0156f2d7667a040ef8fe9104340997df83741";
+      sha256 = "612d5ea2231e237942e56c12e8f833f39a2e0ac337965b32c49eadcb9f66dae8";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/sq/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/sq/thunderbird-78.3.0.tar.bz2";
       locale = "sq";
       arch = "linux-i686";
-      sha256 = "42e2fb9ed08ce138d50e0fdddfc67d9feccbf6e5aa4cfd50d81f2ed493cb2dee";
+      sha256 = "5d62a217f4c91aa5cc81853ad608f963c68e6c7732fffc631aaf20b7599f353e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/sr/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/sr/thunderbird-78.3.0.tar.bz2";
       locale = "sr";
       arch = "linux-i686";
-      sha256 = "72dc5e5f0024c17e4e1b30b3990d1cd1f1fd240da5c32ca4ddf2737290fa4bac";
+      sha256 = "31901b595a8a5ccd6d114398a796f29e37c362f1c56688dc26df3b40c85e5710";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/sv-SE/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/sv-SE/thunderbird-78.3.0.tar.bz2";
       locale = "sv-SE";
       arch = "linux-i686";
-      sha256 = "2f3c882db2034adf74d638fc7a6055bb421fe08f890ac6d3c89433a818b06ca3";
+      sha256 = "d8f22eac71cea9958750c7ea36002dc84b2ba6095982c068bd111b4bd68420c6";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/th/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/th/thunderbird-78.3.0.tar.bz2";
       locale = "th";
       arch = "linux-i686";
-      sha256 = "3830e09d6aab98fddec1e60fea92ec3c5ba51dee63225c219010a37bc80f633a";
+      sha256 = "1379d5f81865bc0650da1d593e460838a08d03672ef10fe702ca02593c8a1d77";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/tr/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/tr/thunderbird-78.3.0.tar.bz2";
       locale = "tr";
       arch = "linux-i686";
-      sha256 = "bdf2cf1a6a0c6cb8ae6d598adf30d84d1f43f399a2135cb041a17329fab78f73";
+      sha256 = "fd58b2af0a6e2f590a44431a1eb2f8eb37e22fa3ae386cf40c7f390305694d08";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/uk/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/uk/thunderbird-78.3.0.tar.bz2";
       locale = "uk";
       arch = "linux-i686";
-      sha256 = "4bd587d7bfcd2ec6bc7516b48199c92dac1f6feac4c66779cae231a7fd436df3";
+      sha256 = "7a22516d75265f612c4fdd37e1adceb515137451654feba80d5061051d68fb84";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/uz/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/uz/thunderbird-78.3.0.tar.bz2";
       locale = "uz";
       arch = "linux-i686";
-      sha256 = "5326d6b4f0dc90925bd26c3300ab5441a0edf706229cbde7121cfadeb6b1457f";
+      sha256 = "bd0027e0a6db2b4334088ea86206854cc2df5e4804e3342d2f030b8de122665e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/vi/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/vi/thunderbird-78.3.0.tar.bz2";
       locale = "vi";
       arch = "linux-i686";
-      sha256 = "ea8db723cb46c60182c4fd557fbb72872cd112c707af66fae20b59a50c595d80";
+      sha256 = "2bb0f40007513364699b7a5b2b14559d4e6b7126bcbaab6a9c4517894004e61c";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/zh-CN/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/zh-CN/thunderbird-78.3.0.tar.bz2";
       locale = "zh-CN";
       arch = "linux-i686";
-      sha256 = "f2d5b1463c426dad638480782473442b6208cefe8fdd0eb74a6e01f75fbe6a52";
+      sha256 = "e8fcbc19671ee573343d69eacff419655c96dff50048c8fccdeed14f713f6482";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.2.2/linux-i686/zh-TW/thunderbird-78.2.2.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.3.0/linux-i686/zh-TW/thunderbird-78.3.0.tar.bz2";
       locale = "zh-TW";
       arch = "linux-i686";
-      sha256 = "3a0bff43f1b6b158ee8f5a80e5457fa17da09ba2270d84089a948b677f228ca7";
+      sha256 = "73593d47d96de6d38cb14ea3be88ccd703c9161dfdb17620653f2ba85ed180a5";
     }
     ];
 }
