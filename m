From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] thunderbird-bin: 78.0 -> 78.0.1
Date: Thu, 16 Jul 2020 06:42:36 +0000
Message-ID: <93227.patch.c9f781e75396@nixpkgs.nixlore.dev>
In-Reply-To: <93227@nixpkgs.nixlore.dev>
References: <93227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93227/commits/c9f781e75396267c2d8d418f0e859fcef294a62d
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../thunderbird-bin/release_sources.nix       | 530 +++++++++---------
 1 file changed, 265 insertions(+), 265 deletions(-)

diff --git a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
index 4da6a221b3e4..6eee907db175 100644
--- a/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
+++ b/pkgs/applications/networking/mailreaders/thunderbird-bin/release_sources.nix
@@ -1,665 +1,665 @@
 {
-  version = "78.0";
+  version = "78.0.1";
   sources = [
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/af/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/af/thunderbird-78.0.1.tar.bz2";
       locale = "af";
       arch = "linux-x86_64";
-      sha256 = "6ff0f696c6caef049d0489085e7b9c3f7240e242c23aef9a36905c67bcbdef33";
+      sha256 = "2050aae67c7058ea8991adbfc8c0533c2df2baccf4b5f9d42c794a914c8b893a";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/ar/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/ar/thunderbird-78.0.1.tar.bz2";
       locale = "ar";
       arch = "linux-x86_64";
-      sha256 = "54b09003901703c2820b20534d403cfbe0b59d7dfb5962cd370049795552e88e";
+      sha256 = "1fc387ed18cae62280795729ce61a04942e319fb1162d54740ed6b3b73198987";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/ast/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/ast/thunderbird-78.0.1.tar.bz2";
       locale = "ast";
       arch = "linux-x86_64";
-      sha256 = "98c159c6ece97f113614107a1ba351901cc4f816d165f6fb2b3ceee7c5fbed6c";
+      sha256 = "cfedbfe2c96814fef42c8e2e4b5aba9f9add0e3c70a2c01ff7528d878a6ab659";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/be/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/be/thunderbird-78.0.1.tar.bz2";
       locale = "be";
       arch = "linux-x86_64";
-      sha256 = "abc376f1525e53aa734d00a8a52d30ba2c95fe0f2d053c54e019eecd35191f47";
+      sha256 = "e1d6ec9ca197d2fe5312b9b0e403e3ee2ee32be05b2d329ff0b21d9c42ba77a6";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/bg/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/bg/thunderbird-78.0.1.tar.bz2";
       locale = "bg";
       arch = "linux-x86_64";
-      sha256 = "a53deb5c4d83719e380b69a41f3a80e634c8d251a1724e1d49e5ad8ac5da1aca";
+      sha256 = "9b8b5322b6808185fcaa9614b7def311ccaf14b0939447a538b8b13fdd7ffcec";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/br/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/br/thunderbird-78.0.1.tar.bz2";
       locale = "br";
       arch = "linux-x86_64";
-      sha256 = "8424ab87bfb1c1622d244961896bf4109fac2a38bccfbc6facfc7ce723a6ef06";
+      sha256 = "1f8429ba0563ab22cb1c30e15ee80d42864f01b0713e37448059335b8f1cdee9";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/ca/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/ca/thunderbird-78.0.1.tar.bz2";
       locale = "ca";
       arch = "linux-x86_64";
-      sha256 = "8283ed7294338be053900ea85e4d9e26ed5ef5a53d419298ddb4d4b0cfd3a8fd";
+      sha256 = "bdee4855e082b473f0434f5a16aa704eadc3ed4b0c186b42aaf5aa600f29d066";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/cak/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/cak/thunderbird-78.0.1.tar.bz2";
       locale = "cak";
       arch = "linux-x86_64";
-      sha256 = "10cca56df7a22ea31fcc3f2fdcc4cea8344727183ca4d7cc1f6d78cd881879d4";
+      sha256 = "9d6188ecacf4b76a91c2f4a8cbabf194eba05ffca54b79b3e0ee44919540e353";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/cs/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/cs/thunderbird-78.0.1.tar.bz2";
       locale = "cs";
       arch = "linux-x86_64";
-      sha256 = "fa476dde45d9f3796e71ed26126ef99569f92344d9c5754dd154df2b79513312";
+      sha256 = "edc391204cfc8c1eb1c93fca5f2ec67708c76fa4a1b972defd55f1645ccb3c56";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/cy/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/cy/thunderbird-78.0.1.tar.bz2";
       locale = "cy";
       arch = "linux-x86_64";
-      sha256 = "319919e66b178aaa86f74717aaf7a7dc54c53c4d400fc0f54d3ff0a4bcb5ea3f";
+      sha256 = "e179d9c7252b2915e84d2cb0e1c0c1b9568374bbe65348456e4dedf2f883023e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/da/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/da/thunderbird-78.0.1.tar.bz2";
       locale = "da";
       arch = "linux-x86_64";
-      sha256 = "9a3eb38c50fb9c1a1fe58899c304884c2a3e295a278feb40296a48f845f4a8e9";
+      sha256 = "53b9e2107a1bc89132e7a3e1d08d4acebff872c19a639100ef1c0ebb4c3d0b2c";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/de/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/de/thunderbird-78.0.1.tar.bz2";
       locale = "de";
       arch = "linux-x86_64";
-      sha256 = "260dd2a5227225168327dca79f44ddba7bef4a1a0411a731a192163b36a217a6";
+      sha256 = "03bed4f7360142dcaa1824ce5deae519a9ba00f43427fbef78246036de159466";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/dsb/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/dsb/thunderbird-78.0.1.tar.bz2";
       locale = "dsb";
       arch = "linux-x86_64";
-      sha256 = "559bdb00b7741897c245d367c5147503e580d446b2a6b90e83af2ac9b64ecdd0";
+      sha256 = "50217d664170eaf71da7a5111337583aad4a181dfd32eb3686f7a31ec6fdf4be";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/el/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/el/thunderbird-78.0.1.tar.bz2";
       locale = "el";
       arch = "linux-x86_64";
-      sha256 = "2f8fdf4aa2347cafa43c1b7e7c7cb6a358878e8470b45d04634566efc089e1a8";
+      sha256 = "b6d1f45955cdd99d097b955e6c2fd017afbfdaa8d0b505d231548acea5d31e74";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/en-CA/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/en-CA/thunderbird-78.0.1.tar.bz2";
       locale = "en-CA";
       arch = "linux-x86_64";
-      sha256 = "e3921e80a168544f41c39d0281ea32a4660fee8146a7a0b85292f360186ad876";
+      sha256 = "f1f9c597816f4a3b30561c186c0944e6fc0fd47616292002d858341a0c6ef5a0";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/en-GB/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/en-GB/thunderbird-78.0.1.tar.bz2";
       locale = "en-GB";
       arch = "linux-x86_64";
-      sha256 = "a1c2c9f9e7a14ad0abf83d7b268c47e0ef13d4bd3966adedd0ad46bcd4c7f8c6";
+      sha256 = "a771190706f3bb163a7962bf4767b9177c324cc3bdc28470375a4ea26022881b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/en-US/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/en-US/thunderbird-78.0.1.tar.bz2";
       locale = "en-US";
       arch = "linux-x86_64";
-      sha256 = "57384c634f511c249c3618adcbbd9d2c0fa2a711c2af145d3a390d0950b94209";
+      sha256 = "428af66882e1abd047491c6a4a317eda6095191bd0ab81308d162c4a3c8d227e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/es-AR/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/es-AR/thunderbird-78.0.1.tar.bz2";
       locale = "es-AR";
       arch = "linux-x86_64";
-      sha256 = "e727f4a725f5e389d99d929fa6792863c74e57e23452e3be1a88a3852c83f7ed";
+      sha256 = "b1fae29c0caa3f2c5cfdea0ee169fa4f080027fd4e0347db6546f335bd7b6759";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/es-ES/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/es-ES/thunderbird-78.0.1.tar.bz2";
       locale = "es-ES";
       arch = "linux-x86_64";
-      sha256 = "2fac6c47b544fa7b663126f137e4850f5bbe1da115a845b99353454ae0c175a0";
+      sha256 = "58c1a11820860e2efe3f38b889962f794e56de4e2d1d94855e10bab1fc4d21af";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/et/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/et/thunderbird-78.0.1.tar.bz2";
       locale = "et";
       arch = "linux-x86_64";
-      sha256 = "e3bf4000c8e5d04ddd9bf0a86dfd8aff02304b5d86c55f649fa43deb3ab9809b";
+      sha256 = "71fac7d3c3e74bff029b5432f8caaa76abdd19d38a64ba6192d371c97a09e353";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/eu/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/eu/thunderbird-78.0.1.tar.bz2";
       locale = "eu";
       arch = "linux-x86_64";
-      sha256 = "3c6249fc0d2707b9472ef5b3876fefc3cbafca617ca27037ad8e98706d509eb5";
+      sha256 = "60492decef4b40d8a24e6c04ae0494b178a47a4782388eca7c3e2c2b7b0823ec";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/fa/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/fa/thunderbird-78.0.1.tar.bz2";
       locale = "fa";
       arch = "linux-x86_64";
-      sha256 = "7e2edcf08b456f53d8274d17e1bcbd9efb997f74b164224d3e153d64ac7fe60e";
+      sha256 = "d3bf790906b9b3c016cce51aeb1671c9d80f28d3c959073bfab0c14dc952d85b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/fi/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/fi/thunderbird-78.0.1.tar.bz2";
       locale = "fi";
       arch = "linux-x86_64";
-      sha256 = "1f6cc927ec2e21a67e61c7d09d93f846d5c1bb1ef54644b618ed806a4541170e";
+      sha256 = "7e6c77c994027e8e941a498d8dcc6e82911cd4b6e3a61c78206fe7bc114ae006";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/fr/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/fr/thunderbird-78.0.1.tar.bz2";
       locale = "fr";
       arch = "linux-x86_64";
-      sha256 = "f471719cecaca31e5a940bb82908648703a37b74f647d7c1c434f8db339ef974";
+      sha256 = "d4e073368df92a81eae6b3480f3d06d461aab18841a0ed64d7f8d1c5b4623168";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/fy-NL/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/fy-NL/thunderbird-78.0.1.tar.bz2";
       locale = "fy-NL";
       arch = "linux-x86_64";
-      sha256 = "405daca824b721680f77e3ad8936246825d132c11da4ec2277a022f899ee2ce7";
+      sha256 = "41e161d7447b64438652210d9091517b42edcf9b011f01c8c1ceb87539acd295";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/ga-IE/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/ga-IE/thunderbird-78.0.1.tar.bz2";
       locale = "ga-IE";
       arch = "linux-x86_64";
-      sha256 = "899127ff4f98f922e405844df1162e66d484443e5a84bb6c575cc28658b52649";
+      sha256 = "a3f1b487d585ed66089b051a01b8b4da6edea684d2bdca94570dcb7cb283c8ba";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/gd/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/gd/thunderbird-78.0.1.tar.bz2";
       locale = "gd";
       arch = "linux-x86_64";
-      sha256 = "183f757b4d70b999064f8a8e495bbe9a6a9783d939811bd93181c9cbf61dc880";
+      sha256 = "ebcedbf87577cffae7ba8ed83e9b9f981fd205e178701084cd2f813e30a8adee";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/gl/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/gl/thunderbird-78.0.1.tar.bz2";
       locale = "gl";
       arch = "linux-x86_64";
-      sha256 = "58130045fbcdbcd10541ea6c2d13b95455af8e5fb9893a80d999b79d814eaf17";
+      sha256 = "ffdfe4c9c22ac161e801d44599fe507c1ab9d7a8f46181cf1cdce023bccc4161";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/he/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/he/thunderbird-78.0.1.tar.bz2";
       locale = "he";
       arch = "linux-x86_64";
-      sha256 = "719ce3b7d4e3841a7092e658f43a8960d68d82ebad6b6dc43d12708a07054a8f";
+      sha256 = "cad855f0c469056e1830d2f08be9c42ee348a5ccf74015585451161a0d7fb432";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/hr/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/hr/thunderbird-78.0.1.tar.bz2";
       locale = "hr";
       arch = "linux-x86_64";
-      sha256 = "49f9f0c18ad45a73361520a055f02b6b8da22419c37c8423dab64ab13f253834";
+      sha256 = "86b80d641ac0e5f7ffbfca3a5539cc1422d67a6b36cefaef9d92d03284955648";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/hsb/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/hsb/thunderbird-78.0.1.tar.bz2";
       locale = "hsb";
       arch = "linux-x86_64";
-      sha256 = "7abc5362bc14853c7a9d93c84f1d04dd5d4f0ebdd7c71c782b83e8f56d716516";
+      sha256 = "062f55ebb24178c604527173511277115cdb49a7bc416f9824359cc700686a7d";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/hu/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/hu/thunderbird-78.0.1.tar.bz2";
       locale = "hu";
       arch = "linux-x86_64";
-      sha256 = "5bb475dc366e9cae5e9e1422bb4f7e1eb1b605dd5e5193ccc253dffc11c4a0aa";
+      sha256 = "281479c1f791cea5c5b64ec103ade785844470d0d803d6298d1f1ec505d7eba8";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/hy-AM/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/hy-AM/thunderbird-78.0.1.tar.bz2";
       locale = "hy-AM";
       arch = "linux-x86_64";
-      sha256 = "c42d6cc12203ac812b5794234ccbd38ea83114844234868cb02004a82e8307ec";
+      sha256 = "cb436991d7bb7705c29fa8b51a6d4c2910689b58210002a3370820917955dd93";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/id/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/id/thunderbird-78.0.1.tar.bz2";
       locale = "id";
       arch = "linux-x86_64";
-      sha256 = "13e4bf8bb6356966d44e4049e2e90f96b097e6a2ec2c54fd39cbf74e45dc4d3e";
+      sha256 = "325319f3d1791c9aa91522c1c6f90aa72d511ad774a190d60a0dfcaf85cce934";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/is/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/is/thunderbird-78.0.1.tar.bz2";
       locale = "is";
       arch = "linux-x86_64";
-      sha256 = "bdf740e2545ad41de9920a213afd6a476f261a15746ffb201461b3d2e0dcf06f";
+      sha256 = "e61096339f49ef5c1ba457e448f80a306c7f9058f280acaade9945d57209af1a";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/it/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/it/thunderbird-78.0.1.tar.bz2";
       locale = "it";
       arch = "linux-x86_64";
-      sha256 = "cd66931d6cff87b16d637340d82d459cac1878fbefdbdb201cf7ed561dc0f6dc";
+      sha256 = "daad0be2b8e9419d47a6ae2fd3b30002d206451f9f8f8a0dfa04199175024647";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/ja/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/ja/thunderbird-78.0.1.tar.bz2";
       locale = "ja";
       arch = "linux-x86_64";
-      sha256 = "10da3af84f726a9aad3dc5c8ca24136831c136cc2e52f6573b27695f33f48a1b";
+      sha256 = "ae8093def67bdde2086d568a2837f427e62f41e0d6ed80d9a64919467e7442e2";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/ka/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/ka/thunderbird-78.0.1.tar.bz2";
       locale = "ka";
       arch = "linux-x86_64";
-      sha256 = "575f382c4f155f93a6cbd5a81fdb988196e2a95d0b8896af454a3cc5e3048d3d";
+      sha256 = "57a1406e4e4d70b5fc23f356aa21a55abddaa3401127f279f58f3f73e6756987";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/kab/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/kab/thunderbird-78.0.1.tar.bz2";
       locale = "kab";
       arch = "linux-x86_64";
-      sha256 = "bffa3681eb858a55c18b5f396bd08464eeeeda1328ec65a7c67fe4d7c7805757";
+      sha256 = "86041ae0c0bd55923256ed64c0ed23f5c3913ed4892dba58d2c064049deecb4c";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/kk/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/kk/thunderbird-78.0.1.tar.bz2";
       locale = "kk";
       arch = "linux-x86_64";
-      sha256 = "866191e1d87c0b00f4bb5f2eaa0e1f66719a7ca68a175d1b30ed9a5735005705";
+      sha256 = "715626b9f4ffdd68ac9b689dbc48cf47d37d93f128e61d999c5dd14219d1bda8";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/ko/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/ko/thunderbird-78.0.1.tar.bz2";
       locale = "ko";
       arch = "linux-x86_64";
-      sha256 = "f66f91f0e0b04344db0e5cbe8d48721448c775ba8f4ac69ceb1d848b7e07cda0";
+      sha256 = "d470fd22fe9e185db70090cf5124697dc9b7015768181748d8976a04cde09239";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/lt/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/lt/thunderbird-78.0.1.tar.bz2";
       locale = "lt";
       arch = "linux-x86_64";
-      sha256 = "2294425187c5e5404af6cbca9b495902fb9bc05354eb6e3866b1e8366ea64e2d";
+      sha256 = "ebd83f3fdf84aea2021fb318671bda5a08a8480b61eff689544566d7c3b4dc5f";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/ms/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/ms/thunderbird-78.0.1.tar.bz2";
       locale = "ms";
       arch = "linux-x86_64";
-      sha256 = "f21e85113e0f63d57f91c61e2830f1a9e721138cc00269d2fcc521d1c74666ff";
+      sha256 = "0a1c461603c60e16ca911fc3bcca0d5d1b6ac29a1a5a63524decb360a960e047";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/nb-NO/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/nb-NO/thunderbird-78.0.1.tar.bz2";
       locale = "nb-NO";
       arch = "linux-x86_64";
-      sha256 = "5b7982cf136c4d6120ffc7e40c65ddbb3495392181e38141ed80e3a67aeb1038";
+      sha256 = "89ef517fe3d97a95306b34212c96e83a3afbd5fa5d9c3c3ca3b019c8b742d422";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/nl/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/nl/thunderbird-78.0.1.tar.bz2";
       locale = "nl";
       arch = "linux-x86_64";
-      sha256 = "d9619e1ca19ef4c75eae31de3dcb6cc23146c4d1b98046473a3ebcfb3a610c52";
+      sha256 = "1c0632de4a2a13fcebd6bf3dadcc6a19125f37b8b54d16a9b8fe57fcde6d84ee";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/nn-NO/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/nn-NO/thunderbird-78.0.1.tar.bz2";
       locale = "nn-NO";
       arch = "linux-x86_64";
-      sha256 = "e9d2a6955fb98c0dc492a5cb16977a1fc7cad778650dd601934bbc9f543b112e";
+      sha256 = "684cfbc77db1f16ed8f271ce1f2700e6d6e486da47cb961bc09b53bda79e773d";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/pa-IN/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/pa-IN/thunderbird-78.0.1.tar.bz2";
       locale = "pa-IN";
       arch = "linux-x86_64";
-      sha256 = "a3279bd605960f37ddc071b0f3d91726a9d911a311c13e9418013c5a1f7a5089";
+      sha256 = "140010e3f1db608d1978f02fd28c0d9305dd4cfc2666b1689eca5e8b7aa64bae";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/pl/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/pl/thunderbird-78.0.1.tar.bz2";
       locale = "pl";
       arch = "linux-x86_64";
-      sha256 = "b22737a3a5b7c5ff3d8d22fd338490b0aff9016049bd7bf6cf6b25f15a027935";
+      sha256 = "1bcb8a7d3936f22286fc6c1a5b0ed492cb345a22406eafedbe439c6737c7c422";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/pt-BR/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/pt-BR/thunderbird-78.0.1.tar.bz2";
       locale = "pt-BR";
       arch = "linux-x86_64";
-      sha256 = "a6a18c8988db47d8163c79c465995aa0d3cd42da97bf2347b5be4d26e09e4628";
+      sha256 = "41b8f99c1f73f16bd4ce4dbd76dea58209487c033a42b02412b237f98bf32903";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/pt-PT/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/pt-PT/thunderbird-78.0.1.tar.bz2";
       locale = "pt-PT";
       arch = "linux-x86_64";
-      sha256 = "8717f41a166cf8e271086987196be9b88f585a70c30119ec15199291bea1819f";
+      sha256 = "864524017e892942d31212acabd4b4b6425153b53cc622df728540d9b65237bf";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/rm/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/rm/thunderbird-78.0.1.tar.bz2";
       locale = "rm";
       arch = "linux-x86_64";
-      sha256 = "02b1131751a82c66341e58b757c1f4e438e5ef8fa44a58b904790c0a5ec66b44";
+      sha256 = "7933777df1f87786842e9615528e3aef3ae0a78ed4089dc5b8472f2d7b7d7b53";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/ro/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/ro/thunderbird-78.0.1.tar.bz2";
       locale = "ro";
       arch = "linux-x86_64";
-      sha256 = "b7d82398f43112b5b9ab1907643cd8c39012246a1e9b74b3c4e37487df7d5bb1";
+      sha256 = "59a2f5b81c777cfb705ec93c395d78b7d73a98cc632efcd980490817ddde06ae";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/ru/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/ru/thunderbird-78.0.1.tar.bz2";
       locale = "ru";
       arch = "linux-x86_64";
-      sha256 = "155c7f4e678f6f3b91c07f2aa1313c08305a2c3166c199a9d8575d58c7448ffe";
+      sha256 = "0954dd904e87505aa849db172351684c477f80395baf46b7ada5bcc6e0614c2a";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/si/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/si/thunderbird-78.0.1.tar.bz2";
       locale = "si";
       arch = "linux-x86_64";
-      sha256 = "1af756f61e5c57c0d6018b3efc0072e55d7344c3a9fd343686bfb16773551503";
+      sha256 = "c8d9c1384f98e8664e73e3b3790dc99aff51c9188116d6dfe8b88a238f09e524";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/sk/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/sk/thunderbird-78.0.1.tar.bz2";
       locale = "sk";
       arch = "linux-x86_64";
-      sha256 = "b06bc92b4ffdfe25a5003f3662ae168600a6ae8855b60353ad68de6a24067d4d";
+      sha256 = "651932961b463312ed8757a26714383d34b5296620e0f957417c0d853e591d9a";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/sl/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/sl/thunderbird-78.0.1.tar.bz2";
       locale = "sl";
       arch = "linux-x86_64";
-      sha256 = "19cc8710f257c229c4700b0a9deab471b1114a21f6cde0838f6a23e29faad6b1";
+      sha256 = "073fc40fbdb1d45b0df5e8984216422e1b79f5740537d9deb11b05b11e9a6622";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/sq/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/sq/thunderbird-78.0.1.tar.bz2";
       locale = "sq";
       arch = "linux-x86_64";
-      sha256 = "13c8c4893947a8178066ce7a767eea21e78b1989c94be4d573f03f98e7f43011";
+      sha256 = "05cab7f922d15f839c73b8405bb1e2785e7f327a0f155595a40936b792852ad4";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/sr/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/sr/thunderbird-78.0.1.tar.bz2";
       locale = "sr";
       arch = "linux-x86_64";
-      sha256 = "68939bdf7b57320dfb608d6487b877baf0d801ef3aaf0da48becd87beb41aa89";
+      sha256 = "26fd9a66bcc583acecaaaec732cefdc4909923fd5ca478f1c9705bf7ad787eff";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/sv-SE/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/sv-SE/thunderbird-78.0.1.tar.bz2";
       locale = "sv-SE";
       arch = "linux-x86_64";
-      sha256 = "36689c205cd7a6f212a5971fcc226631937232173f84cd0a2c40a87f95de001c";
+      sha256 = "610a21baa667f8dce1e9cbd18dbf582af6a9a0c61e574dd509a2121536407e8d";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/th/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/th/thunderbird-78.0.1.tar.bz2";
       locale = "th";
       arch = "linux-x86_64";
-      sha256 = "392267ae08739866f14d2ddf0a853a47d18b2c99856bad369b567e7360d2aff9";
+      sha256 = "520745d3bf636919963a014baa565efbc14a4d5e6d77ba8e1d0cd6b5a8b370cc";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/tr/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/tr/thunderbird-78.0.1.tar.bz2";
       locale = "tr";
       arch = "linux-x86_64";
-      sha256 = "15f45f9794ab34f79951a3b9ef990f25788c45eccd65dd1aab565d2908965c66";
+      sha256 = "91ede7f8e4520586e35b0fefe616477dd9773c047b03c2c92b8264bcdf1131c3";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/uk/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/uk/thunderbird-78.0.1.tar.bz2";
       locale = "uk";
       arch = "linux-x86_64";
-      sha256 = "e9b1765f80620ca7ac534c91656345ecc3218ef8a606b2a8f48f3fc1c170cbc2";
+      sha256 = "46bda6c807fb26e1ba698590912c9f427648e37f26b791697562d912249c519f";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/uz/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/uz/thunderbird-78.0.1.tar.bz2";
       locale = "uz";
       arch = "linux-x86_64";
-      sha256 = "ed2258512e980e3c72b9130b2f5f839dbbff1df05aa5cb948f4519681491ca34";
+      sha256 = "2029d7023605baf17c138031977bb2f36ddbacac605d00e93967b366c22df4ed";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/vi/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/vi/thunderbird-78.0.1.tar.bz2";
       locale = "vi";
       arch = "linux-x86_64";
-      sha256 = "fa23f6d7c4b64776df71b5015743e8dd475cfa2a329370a92d36210711e0fd41";
+      sha256 = "d345f774c89b276a5393b17522d5c7d60f8c661594334e0e6bb8ee06fa134a11";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/zh-CN/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/zh-CN/thunderbird-78.0.1.tar.bz2";
       locale = "zh-CN";
       arch = "linux-x86_64";
-      sha256 = "741bfc0c297a8dc9b5b4348f26886a12c75a81af11b0a6090094e6e21348e6f2";
+      sha256 = "931d29a118de6eb1a73da6d36f919b2b98112b15e15ede6171b39c2b1f85b8b3";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-x86_64/zh-TW/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-x86_64/zh-TW/thunderbird-78.0.1.tar.bz2";
       locale = "zh-TW";
       arch = "linux-x86_64";
-      sha256 = "cd4296eacde34b302c794beeaff0eb46bdf0f12c67aba98172133529506897af";
+      sha256 = "59b7484654101e016819b998c903ac43bf43427a16d288f90cb1ec47efc2c61f";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/af/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/af/thunderbird-78.0.1.tar.bz2";
       locale = "af";
       arch = "linux-i686";
-      sha256 = "300da8f92fff4e596e5d5604002fbb5732bda61d6f54c7f79a20e2fc268a7ce2";
+      sha256 = "5fa7d8defeececcbf3794845695b3c4ff84e4269a26f3eaf709fb67e8549f164";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/ar/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/ar/thunderbird-78.0.1.tar.bz2";
       locale = "ar";
       arch = "linux-i686";
-      sha256 = "e382faafeff426536f355e2a711dbfad7d86de3619a4d3a60868ecd8e9593b40";
+      sha256 = "946887ca372e60fbe401c60d5a2758e49b3e771837d1c4e77073e6f7c569aa8f";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/ast/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/ast/thunderbird-78.0.1.tar.bz2";
       locale = "ast";
       arch = "linux-i686";
-      sha256 = "45c3c612f072277e9dd83fbe22bd4cf9018d481a35ea25334d12f6826c879915";
+      sha256 = "596e5665341f5c2d4551f216e8935bfc4c390666d01464b8c289386a2fd7c168";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/be/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/be/thunderbird-78.0.1.tar.bz2";
       locale = "be";
       arch = "linux-i686";
-      sha256 = "6e9fc38265fb9185915c9447ffb2d38e4e024446039704c8d45b91e152a38f86";
+      sha256 = "e95af9c6be7a8e30b1589a9fe9b7568876dfa920f2d01d3e6c0f0e2ff4f34ea1";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/bg/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/bg/thunderbird-78.0.1.tar.bz2";
       locale = "bg";
       arch = "linux-i686";
-      sha256 = "cc041a49ac017568b815a5e03a37031a6a17c25110b77d37bdb96c4d53d869d0";
+      sha256 = "3c509d3861074c2a5d2da2f0d7f2d3d19a132745dae3ccbbb259e60419b70895";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/br/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/br/thunderbird-78.0.1.tar.bz2";
       locale = "br";
       arch = "linux-i686";
-      sha256 = "3cd798a70f493ac5a75895be3db025bb3793836e21550c3ddea6b27f7dcf6d7e";
+      sha256 = "9dd7e920583f0a3bd0eda01d569142f81f91061ee64703d43685ad277651f13f";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/ca/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/ca/thunderbird-78.0.1.tar.bz2";
       locale = "ca";
       arch = "linux-i686";
-      sha256 = "553ea37490cf180bbb1f0ebcd23d87e82456797ab9f5604ee862227b0854ef12";
+      sha256 = "34026e985a3ee383104e4882d2e9b3025f84b7b36bb9c13233cd56c20b86d2ac";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/cak/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/cak/thunderbird-78.0.1.tar.bz2";
       locale = "cak";
       arch = "linux-i686";
-      sha256 = "307e3234abbcee8a4aeeb46d1b8bb02c8642f1a2140dae9a2d6295bb32548742";
+      sha256 = "c513f2bca776ac47ad40a656ad40eed682c1e1f37d3f8a41686868b10301d700";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/cs/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/cs/thunderbird-78.0.1.tar.bz2";
       locale = "cs";
       arch = "linux-i686";
-      sha256 = "a08537b88425e2b813aed80b94d763d3c31ed9aeecf5b3b8e358c08233997ce5";
+      sha256 = "499148f0871bab7ed8012cde000942815529cfe59d6dfe4a861a937f5bc861d4";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/cy/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/cy/thunderbird-78.0.1.tar.bz2";
       locale = "cy";
       arch = "linux-i686";
-      sha256 = "36b75de4d73075026f256c6502caeebd35a89ca567cbc9fd6db461608b922be1";
+      sha256 = "12e468d45538b0bf2f699bfdc7cc8f294852394175c57a7720ee217dcdd662ca";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/da/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/da/thunderbird-78.0.1.tar.bz2";
       locale = "da";
       arch = "linux-i686";
-      sha256 = "7b81b6b22888c298cba1dba3c9786249ccb0aeba8b93d998a268e33ca249c7cb";
+      sha256 = "e49296cbddfc1a5d27f0b85c9ae16c6fae12aea3fa386c458dc436964214944f";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/de/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/de/thunderbird-78.0.1.tar.bz2";
       locale = "de";
       arch = "linux-i686";
-      sha256 = "e5fa962eb83d4cc7dc2de5a2080a0d06fff4bb3b6e30c53dc979d7bfad8542f5";
+      sha256 = "548c2d3dec0270e859a56e7d85ae08840ba6e1b858f1651e484f197d08840c98";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/dsb/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/dsb/thunderbird-78.0.1.tar.bz2";
       locale = "dsb";
       arch = "linux-i686";
-      sha256 = "3745a7966cb96c79b49e0f8431d8b1e90cd5f01d7ce57eeb4ab3e5f80ddea26b";
+      sha256 = "c130c0adc523580cf771c3a16cc0805563bd4a7f3b0990109972698b4d77f1fe";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/el/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/el/thunderbird-78.0.1.tar.bz2";
       locale = "el";
       arch = "linux-i686";
-      sha256 = "037a51d7e44360a9748420ff584790abca6285d4bab8ee84414cfa602ec4c6aa";
+      sha256 = "9c2b18946cde4e962191442587a7935658217bea530caa89f25f35c9f6c95034";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/en-CA/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/en-CA/thunderbird-78.0.1.tar.bz2";
       locale = "en-CA";
       arch = "linux-i686";
-      sha256 = "a12288cf187b5e3075a23e420bc58ae90370c224b0c73b8706ef52c34705d6d3";
+      sha256 = "3b1a6e1bcc6619221ba29df1af414d2ffe8fa935ec098e95210ba59b5c518239";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/en-GB/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/en-GB/thunderbird-78.0.1.tar.bz2";
       locale = "en-GB";
       arch = "linux-i686";
-      sha256 = "dc3637519c9b40260217e5302dcf4174a66298f98b478d1a6caebe154b9b549f";
+      sha256 = "7fc649ebd174fa6b534b075758ab6895c4c9a78b9bbbc06f135c26f7db24c282";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/en-US/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/en-US/thunderbird-78.0.1.tar.bz2";
       locale = "en-US";
       arch = "linux-i686";
-      sha256 = "8e425ac9e0ac12d6142ef7a397dee969c87aa27fe21010a88d76a91f034328e8";
+      sha256 = "b2a3bab7cde73523f8a516541170cf701db45e15bd46fbd3c200dfa056d0252e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/es-AR/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/es-AR/thunderbird-78.0.1.tar.bz2";
       locale = "es-AR";
       arch = "linux-i686";
-      sha256 = "4da82ae1bed1ac257b878e5f8de6be6490131f15ee9db44de4aa10202a790e5d";
+      sha256 = "af7d15f1776476ef7ea421bb91af9ab1dbffb0369fa12b9054478197b0d902b7";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/es-ES/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/es-ES/thunderbird-78.0.1.tar.bz2";
       locale = "es-ES";
       arch = "linux-i686";
-      sha256 = "706ae91e5d36cc85f35833d5508ab7f3d0b8505491b5a86ca4447139b532b929";
+      sha256 = "4ef89f9997094ff1c57ca7c630ee15fe443e214fb3c8b40253cebf8a83e9e5e0";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/et/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/et/thunderbird-78.0.1.tar.bz2";
       locale = "et";
       arch = "linux-i686";
-      sha256 = "f74858d4b770245f3fa1d4f9ceebd274524dee73320fd4bdeb0e251a5d11c253";
+      sha256 = "f70280ce83fcb31a73a5e7230a3e6ab7abaa776c969cc4d98953bee4529dfac1";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/eu/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/eu/thunderbird-78.0.1.tar.bz2";
       locale = "eu";
       arch = "linux-i686";
-      sha256 = "aa02f9fb911a61da3183df79dc4d3760a5d6a259305da72932ff962cfe390d48";
+      sha256 = "f34516a026d2adbab2cd3730d034abf326113f96f90bbee3889fb0e7cb1b41ba";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/fa/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/fa/thunderbird-78.0.1.tar.bz2";
       locale = "fa";
       arch = "linux-i686";
-      sha256 = "6b41612ea00a38e8bd4d1a796cbf5e3bb6d413cebcb473bcf9c5bde0d074cbfd";
+      sha256 = "d004a5e3c3dcd5d2fcb204e9fafa943d1bf6ad1e6cf11aee88796a4f0149e44e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/fi/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/fi/thunderbird-78.0.1.tar.bz2";
       locale = "fi";
       arch = "linux-i686";
-      sha256 = "f64e3e2e266478c36c50cc19a161dd9496db6f668f2078bc182c1ddeedf3410c";
+      sha256 = "b740e866a690e6a6ecd0e910f63822f546389d297f9c923f38983b5f78be255c";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/fr/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/fr/thunderbird-78.0.1.tar.bz2";
       locale = "fr";
       arch = "linux-i686";
-      sha256 = "eae396eae122ba4bc965fd8036264bf8bf88f52944558c7c1c0891a4254d04ee";
+      sha256 = "eab1bdf57527a2fbe4f7de0a3314eba9966df5a2bb9a998c32a73fa372a7f85e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/fy-NL/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/fy-NL/thunderbird-78.0.1.tar.bz2";
       locale = "fy-NL";
       arch = "linux-i686";
-      sha256 = "3163461706339a7bc34b8d7b83005b2ca962f6b6830b9da32c58aa7613c4efc4";
+      sha256 = "bdd5b279a134e305002b87fb6b708e54132158d111b99bb100efbf2dcbcaa606";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/ga-IE/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/ga-IE/thunderbird-78.0.1.tar.bz2";
       locale = "ga-IE";
       arch = "linux-i686";
-      sha256 = "e2d1d31528e7b2773e898202adc2fefc3fac38843792d6ad57e093d3de6ee4c7";
+      sha256 = "f76ad9888686fb09c33d2fc1f92849adf9102c265b302640d50f4b63803ab416";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/gd/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/gd/thunderbird-78.0.1.tar.bz2";
       locale = "gd";
       arch = "linux-i686";
-      sha256 = "429160e98e24545f7890372eae1f2ef732b3a7ecd6529fde4ca247fbe251475a";
+      sha256 = "54abde7a6b6f6864bd260b1d31dddf1d578b9f9c2b9f928c2bdcbaa141d14163";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/gl/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/gl/thunderbird-78.0.1.tar.bz2";
       locale = "gl";
       arch = "linux-i686";
-      sha256 = "215c0f6f3409200db5c25cf26c2f305917cc7b9b10b734d22be2bea7d4b34443";
+      sha256 = "6d10c320adb9880ce31404034a501f3d349227d851120c2ada5c4edd6b7f4fe9";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/he/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/he/thunderbird-78.0.1.tar.bz2";
       locale = "he";
       arch = "linux-i686";
-      sha256 = "9b13364552d3afdc4fbdd2683d70b32b3f3c91633528c8b3684c7d9060431818";
+      sha256 = "d635c4b9203d03b9bd78b81e507074ba5e6b8c4b066ea996f32d353b557250a6";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/hr/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/hr/thunderbird-78.0.1.tar.bz2";
       locale = "hr";
       arch = "linux-i686";
-      sha256 = "92a043ec615e0f92ff301df498023a31e5a32fdbcb01be0e95ee91917ad88112";
+      sha256 = "0a50d18b9c53ac5d325aa343cf7114307e90d98e2392f0474ea469508c329cb9";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/hsb/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/hsb/thunderbird-78.0.1.tar.bz2";
       locale = "hsb";
       arch = "linux-i686";
-      sha256 = "a73b9619b2da033be6913c4342fe23886a9ba6710a65496878490e3f6c016901";
+      sha256 = "34b1f83011ea6297e11d55a126f8fc8c87fd560e2144a4e64f4b377177ddd0c7";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/hu/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/hu/thunderbird-78.0.1.tar.bz2";
       locale = "hu";
       arch = "linux-i686";
-      sha256 = "b1e938c785946d91e5759cc5f34d75fbbbf421b4f8b5dbe1eee9158fc277198d";
+      sha256 = "6a4f2e4f026efabe45f45bdf691c84e1c393ab223aee045ec8e21092158cc4f7";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/hy-AM/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/hy-AM/thunderbird-78.0.1.tar.bz2";
       locale = "hy-AM";
       arch = "linux-i686";
-      sha256 = "7ad07de9dc366057b004893f3d77900dcd4cb6532127a60b07b343752b96ef96";
+      sha256 = "dd8762372b789ee7bb6d11994f8216cfb9fcf493d6dd27c3b292f29675e9559a";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/id/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/id/thunderbird-78.0.1.tar.bz2";
       locale = "id";
       arch = "linux-i686";
-      sha256 = "51b239fc75b2b0769faab37ba8c03973dc9a275eb8730193100f5d3cfd5b1621";
+      sha256 = "cb811617137d3b57160e64af7b901329b0b6df46f0525ceed04de9a5aaab8bf1";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/is/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/is/thunderbird-78.0.1.tar.bz2";
       locale = "is";
       arch = "linux-i686";
-      sha256 = "69299e2873cd042e64146faa329f72039c079645014270acf08a2a0357a7025e";
+      sha256 = "e0d7e51f390aa0af3dbbb2505fdc6eb5a3560c97b031fb67e14bd4af57868bbf";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/it/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/it/thunderbird-78.0.1.tar.bz2";
       locale = "it";
       arch = "linux-i686";
-      sha256 = "dfc2f83084ea80483a258e2ef879bcdd31256c55920f2d86fa170dd0ba432091";
+      sha256 = "9c88972bd6ee1ab726e16a6eaba32aa78e3d8475506d3394254337eedc47a9fb";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/ja/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/ja/thunderbird-78.0.1.tar.bz2";
       locale = "ja";
       arch = "linux-i686";
-      sha256 = "7b1cbca9399856b3c413e7277617c808b3f670c6470e3c243c6fde9aa035d563";
+      sha256 = "0fad6c18b92fcec16684bd9905dd0a3b6bcbdf8c2bfd6d271baea48849a0fa8e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/ka/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/ka/thunderbird-78.0.1.tar.bz2";
       locale = "ka";
       arch = "linux-i686";
-      sha256 = "2ab93932f7e567b3e9ebae4fd4c1d032917c656408b5b74cfd51f0e35bf14af6";
+      sha256 = "75c454ca20ea0667caab5223c55a210f68165fc72b1493fc8afc76881cfa823c";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/kab/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/kab/thunderbird-78.0.1.tar.bz2";
       locale = "kab";
       arch = "linux-i686";
-      sha256 = "c6bf87d821095326487e4822e6c373b4c5ec9ebd9dfcee511c4b85031ae7caa2";
+      sha256 = "8a928f4b5fa7d0374e361a47857c85a34d271d2cbbc760332a6e588e3361fa62";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/kk/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/kk/thunderbird-78.0.1.tar.bz2";
       locale = "kk";
       arch = "linux-i686";
-      sha256 = "06cd2284afca05ebfb16ebabd128d66f8a45751fc7a5c1f4ef39a2753dc8e88c";
+      sha256 = "18b851bc36799910965c3eb14a8c9a57f29dde91c570e25a8f7f172a8bea7771";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/ko/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/ko/thunderbird-78.0.1.tar.bz2";
       locale = "ko";
       arch = "linux-i686";
-      sha256 = "bbbb6e7c1c444168ab9b7c3797ca1bffa3c885980e2f215c914780a1ae5d1871";
+      sha256 = "108142a8cbd48dfe07626f4672178a35c5f253c84efcb924c7bd4c1531f6ab38";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/lt/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/lt/thunderbird-78.0.1.tar.bz2";
       locale = "lt";
       arch = "linux-i686";
-      sha256 = "b64e1a057623a85841137b7aae1832d4757766ac1d37452453a0130582043474";
+      sha256 = "5c65eb6b01e8fe82db99390ae889870cad107d4307e02b04d5f9390eee81f098";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/ms/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/ms/thunderbird-78.0.1.tar.bz2";
       locale = "ms";
       arch = "linux-i686";
-      sha256 = "eaeb81daf522f0282d57c5b77f54b736c9a723c3a2ad0ddbc2501683cd3dff63";
+      sha256 = "78ce19d598b2fa59ecea9d6fd4e67e93b2ba00b2e9569579f687700486e80c24";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/nb-NO/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/nb-NO/thunderbird-78.0.1.tar.bz2";
       locale = "nb-NO";
       arch = "linux-i686";
-      sha256 = "5db8562f43efcfff4f950c1e2f6837d8ceb9e73543e7c7dd75e695709defbc61";
+      sha256 = "e8a1f9f4666a3ee423c5541c61fccfe448989d0d7d4840dd36bbc0826cb96537";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/nl/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/nl/thunderbird-78.0.1.tar.bz2";
       locale = "nl";
       arch = "linux-i686";
-      sha256 = "77ea8f460f82d05369ff110b85c4b995623caa7b62e38ebb5d8e0f7ecbfeabd6";
+      sha256 = "f9292bdc80157d2e2076b7be81af66813aeabc722356c3e514ae18638720192b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/nn-NO/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/nn-NO/thunderbird-78.0.1.tar.bz2";
       locale = "nn-NO";
       arch = "linux-i686";
-      sha256 = "83d2439498fca42c3b4095515c9359f89500bd11029fa58ba19e6058d3b696dc";
+      sha256 = "956b0c99d47845c9b0a1c7d101f576e5b4a7a514893da938d36616db9f5bfce9";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/pa-IN/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/pa-IN/thunderbird-78.0.1.tar.bz2";
       locale = "pa-IN";
       arch = "linux-i686";
-      sha256 = "805947c3014c660ec66d5382dce6a733efe196b45b445a7d2467e209ce889727";
+      sha256 = "50cdbca944f98eef40479a9070b58729f7f743bda55925c74b6410c163ac784f";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/pl/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/pl/thunderbird-78.0.1.tar.bz2";
       locale = "pl";
       arch = "linux-i686";
-      sha256 = "a7eade7fc0b68361e0a8d6a1cde62d7253f938dc0e93fda56d0ed296304b162f";
+      sha256 = "fe2de7bba7b057022e02f040bb65ddfababb39999fcc573e65cd2bc0c848cf41";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/pt-BR/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/pt-BR/thunderbird-78.0.1.tar.bz2";
       locale = "pt-BR";
       arch = "linux-i686";
-      sha256 = "7e5a89cc9460ef65f1b5141d7bbbfd39f2d38aac599b50c8f57b39ff2218f7db";
+      sha256 = "6b219f0cb715f2d5a3fa72f34b079b401d850f571a9b2ad21c97871a5b83b9af";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/pt-PT/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/pt-PT/thunderbird-78.0.1.tar.bz2";
       locale = "pt-PT";
       arch = "linux-i686";
-      sha256 = "809945bd2390457d2ffc1f232e120aa68c0e8232a69d14b6cd1207ed4fc62bae";
+      sha256 = "deca0d48ba8bb002444c3649514a2d7e39a698c75382ab53df080ff2c484eee4";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/rm/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/rm/thunderbird-78.0.1.tar.bz2";
       locale = "rm";
       arch = "linux-i686";
-      sha256 = "82849eb2a8db39d99cc1fb514d0a4a78c1380fa5ad75434d0969860b5fa0c5f3";
+      sha256 = "3799e8dbdf5edd6be276ce4634418c1bbc52862a5366d43460e1bf727f11c27d";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/ro/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/ro/thunderbird-78.0.1.tar.bz2";
       locale = "ro";
       arch = "linux-i686";
-      sha256 = "c9abc67c0612e3da4d9519d93cd87718898e6465f8275cae9edd7127f3e9c964";
+      sha256 = "a599d873eeb1ecff1c7df37ff89b9e71527192d65c3b0e593d87b0c68bc28062";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/ru/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/ru/thunderbird-78.0.1.tar.bz2";
       locale = "ru";
       arch = "linux-i686";
-      sha256 = "77c7e1f174c5540bc683ae71653392e24dd70737f6a6f9298c746cdbbb1f2e3d";
+      sha256 = "b488c44be9c1acd9715f9b872e61f1c8f4a0cedcdda6d291f8ad165013b5f06b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/si/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/si/thunderbird-78.0.1.tar.bz2";
       locale = "si";
       arch = "linux-i686";
-      sha256 = "d45b2a6492fd732652ac4d160b74f612261c33dee7f8f7c21bb1a8e0d45d72a1";
+      sha256 = "b60c002886df2ab941fb5c445d6b33d31de8a2d9feb15523c2af561da7ab09d9";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/sk/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/sk/thunderbird-78.0.1.tar.bz2";
       locale = "sk";
       arch = "linux-i686";
-      sha256 = "cb4e2492618d70b67b2deb803ed5d02a2851dbdad26098c305c804017d27290e";
+      sha256 = "0c59cc63c01ddf7564331a6a9f2ba89c5ab263c227f517c9fa066a3c7f8e8a55";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/sl/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/sl/thunderbird-78.0.1.tar.bz2";
       locale = "sl";
       arch = "linux-i686";
-      sha256 = "b731685c0de6ba0350259f84a2b4c597849459bbe5cd632796a09370d2697ab0";
+      sha256 = "2039f31a243f43553c893232d79a27cbc249bf73f083ed05b2914333dea6c5bb";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/sq/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/sq/thunderbird-78.0.1.tar.bz2";
       locale = "sq";
       arch = "linux-i686";
-      sha256 = "4c2013d3b64cceec11bbf58cfd3dd306653410ffde95ffdc649c3ffd2390e542";
+      sha256 = "f46914a1a18d989c385f29cd34f95f409f5d56d601b279d8106aa8f224a61c26";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/sr/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/sr/thunderbird-78.0.1.tar.bz2";
       locale = "sr";
       arch = "linux-i686";
-      sha256 = "ad0fbf13c2e0aea8b5ba97516d0ec53bf2fd4868155e66df5297cc95a27246db";
+      sha256 = "a72776da8c85de9f970f1a55ef2f56d2e9fd3fd73b7e6d39761ab6bca7066980";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/sv-SE/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/sv-SE/thunderbird-78.0.1.tar.bz2";
       locale = "sv-SE";
       arch = "linux-i686";
-      sha256 = "4af730894f076b9a48afd5a202f7e78a11f050a11e5e2011726370e1b14ce70f";
+      sha256 = "466378b9542c4a8550fc6e7143fe56e04e5ae15a20bc6ddec5da4eea231fb928";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/th/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/th/thunderbird-78.0.1.tar.bz2";
       locale = "th";
       arch = "linux-i686";
-      sha256 = "901c62b2adabd67d98314a18782638c8f7e9f55d8ebcb0686b2c7355696f71f8";
+      sha256 = "7943c3257f4ef6a842008b0fd6171f87e99043263ccaf4666850ccebec28725f";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/tr/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/tr/thunderbird-78.0.1.tar.bz2";
       locale = "tr";
       arch = "linux-i686";
-      sha256 = "ac7794552303525a4b72dac166624c06b7392fbdb063144a793a39d4ad6fbac0";
+      sha256 = "a5120107b8fc5418c49d70cf61730ea2b8e833d21d8e6b797d64d2637803709b";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/uk/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/uk/thunderbird-78.0.1.tar.bz2";
       locale = "uk";
       arch = "linux-i686";
-      sha256 = "890373ce0813c7cd4cf8eec39af6a362d1e88c4bf967ccb3482b7dbb806dd228";
+      sha256 = "a85b53cd72b313e49ab439f9b1900c4e8f7610be085d757bda4123f5e9293cd8";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/uz/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/uz/thunderbird-78.0.1.tar.bz2";
       locale = "uz";
       arch = "linux-i686";
-      sha256 = "0153af7da918e0b3a9d50e2970f946dcc3ca2ba0b92782f82917153a2fb850b5";
+      sha256 = "7dcce5d00f6e83b756f3b83067fcf78d00240cb540815e3e63d40302272d5e4c";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/vi/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/vi/thunderbird-78.0.1.tar.bz2";
       locale = "vi";
       arch = "linux-i686";
-      sha256 = "55ba1938bc0b894f92bb17435b0bbf19e15da8163dfcfb377b87db02aff8e564";
+      sha256 = "4b94684748f81444d8a8beeac54053673bb4705b6284f8b5d86a5f03fb9a2ce8";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/zh-CN/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/zh-CN/thunderbird-78.0.1.tar.bz2";
       locale = "zh-CN";
       arch = "linux-i686";
-      sha256 = "921619f82d094b35d74dd54071191ce00487aeb90190e2d2b6f229610e016878";
+      sha256 = "346222badaa7b34a7e21f28045c68be815d187a5d34432446b7ffb8b959fea0e";
     }
-    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0/linux-i686/zh-TW/thunderbird-78.0.tar.bz2";
+    { url = "http://archive.mozilla.org/pub/thunderbird/releases/78.0.1/linux-i686/zh-TW/thunderbird-78.0.1.tar.bz2";
       locale = "zh-TW";
       arch = "linux-i686";
-      sha256 = "28a03fc23a2961bdb1ea3cf1fa08be57302627071f4dc096eb9aca58124e5058";
+      sha256 = "deecd348a6c260bc50b1e112966d736ee4bc211a1f42f791f37b10a69f7c1c2a";
     }
     ];
 }
