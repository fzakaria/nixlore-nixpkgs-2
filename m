From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] firefox-{beta,devedition}-bin: add Mac sources
Date: Fri, 07 Oct 2022 09:44:22 +0000
Message-ID: <194908.patch.1cabe1fead4e@nixpkgs.nixlore.dev>
In-Reply-To: <194908@nixpkgs.nixlore.dev>
References: <194908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194908/commits/1cabe1fead4e20d4259c1002d2a66889b2bf821d
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/firefox-bin/beta_sources.nix     | 505 ++++++++++++++++++
 .../firefox-bin/devedition_sources.nix        | 505 ++++++++++++++++++
 2 files changed, 1010 insertions(+)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix
index 348942074316..0f78c0468061 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/beta_sources.nix
@@ -1011,5 +1011,510 @@
       arch = "linux-i686";
       sha256 = "54a741ba7dfd42669ef34725c9812acb30288355d2e65a7ad6c787dbc5131b2e";
     }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/ach/Firefox%20117.0b3.dmg";
+      locale = "ach";
+      arch = "mac";
+      sha256 = "970e01dc3d0753fbda7547d8e8596093a99cab126e8fcd9a5c31027f68309af4";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/af/Firefox%20117.0b3.dmg";
+      locale = "af";
+      arch = "mac";
+      sha256 = "0dca50eaf7bc41a23bdfc41d5b84018aec548577943dc42081262062b5a1adae";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/an/Firefox%20117.0b3.dmg";
+      locale = "an";
+      arch = "mac";
+      sha256 = "9334a2d0463799bbde9a7942fae50dda8a850c7adeeed5c6df633c01e4a46d18";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/ar/Firefox%20117.0b3.dmg";
+      locale = "ar";
+      arch = "mac";
+      sha256 = "a14f238204f4960e903d171ec1961a1edef07e6ec71c5c709945eb54c767064d";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/ast/Firefox%20117.0b3.dmg";
+      locale = "ast";
+      arch = "mac";
+      sha256 = "2de0cf3c106d8ce82a47c5eaefa71454dd2cf604988afe88f4d9d735dfd2fb9a";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/az/Firefox%20117.0b3.dmg";
+      locale = "az";
+      arch = "mac";
+      sha256 = "5fb70a67728572300c23cd5dfe46b265aac9e36eec1665e625d45c628c68aaa8";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/be/Firefox%20117.0b3.dmg";
+      locale = "be";
+      arch = "mac";
+      sha256 = "5ceabc49cc9192f2df84cf379607065fb653342b30baa86dc1b14252bbb8cf62";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/bg/Firefox%20117.0b3.dmg";
+      locale = "bg";
+      arch = "mac";
+      sha256 = "d4234b0637009f9e59c3ecc655874f8286a63eaf1da7fb11e57e03e420565217";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/bn/Firefox%20117.0b3.dmg";
+      locale = "bn";
+      arch = "mac";
+      sha256 = "45c9c0bd7bf80d5dfd104286c6b881786899f4464cbcf55fb4c81373ce08214e";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/br/Firefox%20117.0b3.dmg";
+      locale = "br";
+      arch = "mac";
+      sha256 = "f33fb5f25ad2f4eb9686f68d23b53afa3ef4d8fae2b720fb2da790dfd7a568d0";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/bs/Firefox%20117.0b3.dmg";
+      locale = "bs";
+      arch = "mac";
+      sha256 = "a4315d7199ab4197d10b85cb1b257918d6d8ee86006bba6676167fc2c6578099";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/ca-valencia/Firefox%20117.0b3.dmg";
+      locale = "ca-valencia";
+      arch = "mac";
+      sha256 = "02ff60ad2caf5ac59cb9357c3c641dcb122d2c21035101f10807ad0c3fb2ec82";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/ca/Firefox%20117.0b3.dmg";
+      locale = "ca";
+      arch = "mac";
+      sha256 = "45ea636e8d5ce282fa8236c010216470c67997a0021c5b28dff5a1272720f3d7";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/cak/Firefox%20117.0b3.dmg";
+      locale = "cak";
+      arch = "mac";
+      sha256 = "3c6c185c01054361c6749b1deb716c91208df54a8d789c9854f0cf1afc4d8719";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/cs/Firefox%20117.0b3.dmg";
+      locale = "cs";
+      arch = "mac";
+      sha256 = "18be18538d961bbf0c2eadbd2c1044772189ff85dc1fbf9bc79db0d991a477ca";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/cy/Firefox%20117.0b3.dmg";
+      locale = "cy";
+      arch = "mac";
+      sha256 = "a8165d667ee833a4d56a2afa6de217c7a56b8bc9da91a37b7a8cbdedc112f1e2";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/da/Firefox%20117.0b3.dmg";
+      locale = "da";
+      arch = "mac";
+      sha256 = "49ac1eea93716a450690d1f7d9a30079e1b426efa7be4e6677e381211f426fbd";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/de/Firefox%20117.0b3.dmg";
+      locale = "de";
+      arch = "mac";
+      sha256 = "496fcb4374e0f987e7ddf5890baa524942f3dae8ff4474f907d11cdd701afc3e";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/dsb/Firefox%20117.0b3.dmg";
+      locale = "dsb";
+      arch = "mac";
+      sha256 = "07627357df0f3cea2b05765a41037f839d8ec65492f38b4861a335d1dd563ac7";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/el/Firefox%20117.0b3.dmg";
+      locale = "el";
+      arch = "mac";
+      sha256 = "4fb26f8fc513faa981e077344663a40101cb0726c2b434a446df573684c15cda";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/en-CA/Firefox%20117.0b3.dmg";
+      locale = "en-CA";
+      arch = "mac";
+      sha256 = "6ec11fabe558bc261c95be74750f6334a24977c468559e17a0c849acc66c8219";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/en-GB/Firefox%20117.0b3.dmg";
+      locale = "en-GB";
+      arch = "mac";
+      sha256 = "e3e20be5e524fce59d04197f9dd3d6ef2a8fceb4cf9024e6e8804988612e9bc9";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/en-US/Firefox%20117.0b3.dmg";
+      locale = "en-US";
+      arch = "mac";
+      sha256 = "be6b6f53b5d2897b3489c19f813d98c4e68ddabd18828c6de69d1ba5cfe87ad9";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/eo/Firefox%20117.0b3.dmg";
+      locale = "eo";
+      arch = "mac";
+      sha256 = "92b92b7ce6f98d466a8bad32e77db0f9f109213761a6ababfa28d5ea825e03e9";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/es-AR/Firefox%20117.0b3.dmg";
+      locale = "es-AR";
+      arch = "mac";
+      sha256 = "af805e1b9cec103b9753562ffe73e079df200d670c376d1edcc64d93f11c0aa4";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/es-CL/Firefox%20117.0b3.dmg";
+      locale = "es-CL";
+      arch = "mac";
+      sha256 = "c45efc592ac12f9c94422ac10fa657ab8cbd3617a43507d52aa1b7c3efc95b6b";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/es-ES/Firefox%20117.0b3.dmg";
+      locale = "es-ES";
+      arch = "mac";
+      sha256 = "4c9e1d4ebfa6492729f27bd4c4556c7114b3e8a198f0c590b15136748b286de5";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/es-MX/Firefox%20117.0b3.dmg";
+      locale = "es-MX";
+      arch = "mac";
+      sha256 = "74485a4a7993d8f9a9c5933c049ccf3549242effd5702855f782edba93e7b57a";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/et/Firefox%20117.0b3.dmg";
+      locale = "et";
+      arch = "mac";
+      sha256 = "a1713a6fe7941c04c9e4002229e7b5be89dbf1c0963a04e7b59d637b7fdfbeba";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/eu/Firefox%20117.0b3.dmg";
+      locale = "eu";
+      arch = "mac";
+      sha256 = "630f5c049ed931275aa36abfd4ff7e721fbe76d3858bd298225628d9d9fe04a1";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/fa/Firefox%20117.0b3.dmg";
+      locale = "fa";
+      arch = "mac";
+      sha256 = "7f601d66ecc59ffa6731d51b42083302df2c8fedd245c3708b2059542f57d053";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/ff/Firefox%20117.0b3.dmg";
+      locale = "ff";
+      arch = "mac";
+      sha256 = "c654a64907877a51c3e450df1b59414cded5ca5bd7deb233f111355a735abd20";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/fi/Firefox%20117.0b3.dmg";
+      locale = "fi";
+      arch = "mac";
+      sha256 = "3602f90917834e681507fe5fdead1e23c365205f276d8cba337b1a03b6089b7f";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/fr/Firefox%20117.0b3.dmg";
+      locale = "fr";
+      arch = "mac";
+      sha256 = "b90c1568748edf62104e71ef2c4e81afc872c584c95e1e1e2fbd346d88e013f2";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/fur/Firefox%20117.0b3.dmg";
+      locale = "fur";
+      arch = "mac";
+      sha256 = "9bf7bf315365a856a5889f08cb7f17f37b335515ac9f23088cb7fac63abd58b2";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/fy-NL/Firefox%20117.0b3.dmg";
+      locale = "fy-NL";
+      arch = "mac";
+      sha256 = "1c0010fe0bff3afbdabbfe1ac07eabd71ddbe62c460cfedb92a977a589a52634";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/ga-IE/Firefox%20117.0b3.dmg";
+      locale = "ga-IE";
+      arch = "mac";
+      sha256 = "a3b7545e97b5f6d481f828e774b23d380c56cd9d8434d655c86761e4882adb76";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/gd/Firefox%20117.0b3.dmg";
+      locale = "gd";
+      arch = "mac";
+      sha256 = "0c8c381757c2d1701d63f416b3fab263b030a63f4c1f09c8c15eb58bfea55997";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/gl/Firefox%20117.0b3.dmg";
+      locale = "gl";
+      arch = "mac";
+      sha256 = "5e1ac36d535e3c5ed78c5cc5157856e0dbf746bf5c14e3984f49b719e1017ce9";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/gn/Firefox%20117.0b3.dmg";
+      locale = "gn";
+      arch = "mac";
+      sha256 = "66366d822c5cc36c8ba47819edbe516d1a67af30814009c8ad602b15130c9e32";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/gu-IN/Firefox%20117.0b3.dmg";
+      locale = "gu-IN";
+      arch = "mac";
+      sha256 = "c285fec81ca8bbcb51b26da906292a782995fb6e11395b7f6d2b83473d50d855";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/he/Firefox%20117.0b3.dmg";
+      locale = "he";
+      arch = "mac";
+      sha256 = "ae12e8934659ebe8386d1f2d89e3e111e2785fc3486d9a10b24b96896c8d5b75";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/hi-IN/Firefox%20117.0b3.dmg";
+      locale = "hi-IN";
+      arch = "mac";
+      sha256 = "b44766291e25c2a781743a4939d0e534bda0d62fd9f5f5d12f7a6bb470c44e7a";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/hr/Firefox%20117.0b3.dmg";
+      locale = "hr";
+      arch = "mac";
+      sha256 = "63044fef51cd9366009d05825303b0727397aa86edd067eb877cd00eff0fb753";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/hsb/Firefox%20117.0b3.dmg";
+      locale = "hsb";
+      arch = "mac";
+      sha256 = "42c023b3ddac45cdaa763621f416d59c0c919732caee845165db6c4a7135f570";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/hu/Firefox%20117.0b3.dmg";
+      locale = "hu";
+      arch = "mac";
+      sha256 = "ce632ce38cdff2cf55093e8bf98c1c4c82db329aebc0660fb85f70396643759d";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/hy-AM/Firefox%20117.0b3.dmg";
+      locale = "hy-AM";
+      arch = "mac";
+      sha256 = "708c3249120b8575a774dcb0cb0a21bf2ac7a700dd4cf7fbd4163df6e1881eb9";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/ia/Firefox%20117.0b3.dmg";
+      locale = "ia";
+      arch = "mac";
+      sha256 = "1b9b6f7148d5f2af8f2e06f8397c24b2d0f1074fed0f3ad320efc0153f2e69e9";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/id/Firefox%20117.0b3.dmg";
+      locale = "id";
+      arch = "mac";
+      sha256 = "d94a6d43c30dd3ebe32f18e627425ca1941ef99be91d478a3333daba4e1c2af0";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/is/Firefox%20117.0b3.dmg";
+      locale = "is";
+      arch = "mac";
+      sha256 = "19ea7623b06962e2ddef50fa75e88182fbfe408deef9343e6bb29734899790f0";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/it/Firefox%20117.0b3.dmg";
+      locale = "it";
+      arch = "mac";
+      sha256 = "04417de136be09a9a524b310bdad186cd41e9592849ef2e220d4018a78e969e8";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/ja-JP-mac/Firefox%20117.0b3.dmg";
+      locale = "ja-JP-mac";
+      arch = "mac";
+      sha256 = "edb6bad1703d206ff1d83f80d95abcf2df534c25732d3833a9180ce410c9b944";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/ka/Firefox%20117.0b3.dmg";
+      locale = "ka";
+      arch = "mac";
+      sha256 = "5dd6f3db2881ffdcbb5fc7294d3f00b5520cc88241be9ce27e275bd002bf2183";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/kab/Firefox%20117.0b3.dmg";
+      locale = "kab";
+      arch = "mac";
+      sha256 = "43ba7a5e9bcfbac164ea9fd9500bb36b6b138c1a1c50a1cea2b14acecb353cde";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/kk/Firefox%20117.0b3.dmg";
+      locale = "kk";
+      arch = "mac";
+      sha256 = "38c80abccf5a0af5cd2c4399dca3af8a72c1479bcb6b9bdb3bad8e086f453fea";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/km/Firefox%20117.0b3.dmg";
+      locale = "km";
+      arch = "mac";
+      sha256 = "24308a7cd70ef979264965fe3631eb1adc751fa3110843e45e9a63e12dcda130";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/kn/Firefox%20117.0b3.dmg";
+      locale = "kn";
+      arch = "mac";
+      sha256 = "4cf1858658b605e401ab809f14fe3570172854cebd207fc54f982fb339d2bd0d";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/ko/Firefox%20117.0b3.dmg";
+      locale = "ko";
+      arch = "mac";
+      sha256 = "6a403ca5ba472a459653235852c3d03982554338d0928b9cf7f41b5f167929f3";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/lij/Firefox%20117.0b3.dmg";
+      locale = "lij";
+      arch = "mac";
+      sha256 = "ae4cc5e3e9a359c607c737ceed29926448c4b3b562db58a072d8c68396743391";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/lt/Firefox%20117.0b3.dmg";
+      locale = "lt";
+      arch = "mac";
+      sha256 = "35c41f757b5b866c676fdcbefde802ca16851e5f1c36dadee87239f46996c76b";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/lv/Firefox%20117.0b3.dmg";
+      locale = "lv";
+      arch = "mac";
+      sha256 = "7770a059c25824b7d5b18c289a9dac1b01c258e2b6f5a5367b1f049c65ab706d";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/mk/Firefox%20117.0b3.dmg";
+      locale = "mk";
+      arch = "mac";
+      sha256 = "062878ed3f3b2a721b75d676b801acba9db3ced3a14f58e64f6982cc860cff4a";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/mr/Firefox%20117.0b3.dmg";
+      locale = "mr";
+      arch = "mac";
+      sha256 = "c294356491b5a656885e46175cdf3b7f8fa522772e5cd184ab78a16bc604ed83";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/ms/Firefox%20117.0b3.dmg";
+      locale = "ms";
+      arch = "mac";
+      sha256 = "405fc7d8dcfb571280e0be03b742a4f3d78d78760738c9cd8a4df378c1ad0427";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/my/Firefox%20117.0b3.dmg";
+      locale = "my";
+      arch = "mac";
+      sha256 = "a6553a189408f8fa1123351e2fd606362be05148656fbf76cc54181adc3cf524";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/nb-NO/Firefox%20117.0b3.dmg";
+      locale = "nb-NO";
+      arch = "mac";
+      sha256 = "729da0a8ad85cd7fac1c1da847420a0c0f70cbf15fa433309885e07c2e6cc5f8";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/ne-NP/Firefox%20117.0b3.dmg";
+      locale = "ne-NP";
+      arch = "mac";
+      sha256 = "d7424b127c03ad71eb75bb10b146fc34ca1a284486d9053fad8e0841ee017ae1";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/nl/Firefox%20117.0b3.dmg";
+      locale = "nl";
+      arch = "mac";
+      sha256 = "a9dc92c508eee4cb3557a1b6bcdae2a66e27da896da6e154aecd85f88a6dfae6";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/nn-NO/Firefox%20117.0b3.dmg";
+      locale = "nn-NO";
+      arch = "mac";
+      sha256 = "43fb7d184846acbbfd4d76c7dc12930109d826ed748d9f892b4081f913ddb745";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/oc/Firefox%20117.0b3.dmg";
+      locale = "oc";
+      arch = "mac";
+      sha256 = "a4cf5fa11676cc04ca51c1c45c223371cb0daa4a87f3f389f8650eccab089066";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/pa-IN/Firefox%20117.0b3.dmg";
+      locale = "pa-IN";
+      arch = "mac";
+      sha256 = "de961a3f1d283c72f05970e25aab6078992405de3de763dd485a41eafcd24cc4";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/pl/Firefox%20117.0b3.dmg";
+      locale = "pl";
+      arch = "mac";
+      sha256 = "d1f64a6dd43601b2d6f1d123d6e1ccee75aa1fd1c08bf54ebc6f1a43203518da";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/pt-BR/Firefox%20117.0b3.dmg";
+      locale = "pt-BR";
+      arch = "mac";
+      sha256 = "216ced90d54d1eb464a99bd368ccc31891cd60ddce6914efa701cd5ad9ccec74";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/pt-PT/Firefox%20117.0b3.dmg";
+      locale = "pt-PT";
+      arch = "mac";
+      sha256 = "c8a374bf2ad4352dec6fe6e5f0fd2d926993fd1c2e4a468f35300270145ab384";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/rm/Firefox%20117.0b3.dmg";
+      locale = "rm";
+      arch = "mac";
+      sha256 = "67ad16e4a0289df60c2d7771d0e0054b7b2397e9c01ea7bf347bdfc4949ab05d";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/ro/Firefox%20117.0b3.dmg";
+      locale = "ro";
+      arch = "mac";
+      sha256 = "0d3ae48bb3fcdd4aa85336b17cfd98dadf292cd19074b6d212379669a60ce9b8";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/ru/Firefox%20117.0b3.dmg";
+      locale = "ru";
+      arch = "mac";
+      sha256 = "84deed2bce6b455d6f1cce4c0775d77fb18fbdda0e880fc282c7900d453ad6e0";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/sc/Firefox%20117.0b3.dmg";
+      locale = "sc";
+      arch = "mac";
+      sha256 = "6bb3fd531fac9d76c2cf39f6c276905314ceef13b91afb4dddc40d0a1b7f339d";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/sco/Firefox%20117.0b3.dmg";
+      locale = "sco";
+      arch = "mac";
+      sha256 = "087f655808429648daeb7a2e58901fc7db7d68948f5a0a82692a9ad47c517c16";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/si/Firefox%20117.0b3.dmg";
+      locale = "si";
+      arch = "mac";
+      sha256 = "cdac5aef5253aabb984670aa7365a1a02ed5cbbc53cb1b25afa67efe087f0f36";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/sk/Firefox%20117.0b3.dmg";
+      locale = "sk";
+      arch = "mac";
+      sha256 = "a4b8065cdd32e2235d8cc6f9e79d5276d3368f2e8d60f2cb0d2052d2ab36b783";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/sl/Firefox%20117.0b3.dmg";
+      locale = "sl";
+      arch = "mac";
+      sha256 = "f731ed6a069e0fd1f5f66605f5bcf1300aea5ba6b99b4f6c1a24efef8d317032";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/son/Firefox%20117.0b3.dmg";
+      locale = "son";
+      arch = "mac";
+      sha256 = "cd750f6307ab298be638e6dfebe722dc43c7c69c1533164a72b63678fd27e566";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/sq/Firefox%20117.0b3.dmg";
+      locale = "sq";
+      arch = "mac";
+      sha256 = "e538f0aee8bc0800928cc770d30bec23b1d9229d5610f5a94409ec3aa82b4117";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/sr/Firefox%20117.0b3.dmg";
+      locale = "sr";
+      arch = "mac";
+      sha256 = "037aa3c54bd6b60d4601974142afa2abaa0e20a4d445e248313b69399f944630";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/sv-SE/Firefox%20117.0b3.dmg";
+      locale = "sv-SE";
+      arch = "mac";
+      sha256 = "aafa3ab86e28dcd2a3afe51912c4064a8b9b9da460192f1d0270c454255eaaf8";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/szl/Firefox%20117.0b3.dmg";
+      locale = "szl";
+      arch = "mac";
+      sha256 = "07d5e5e359c147444f1465b2770daf297b3777bf50577a07c9c35f182b436468";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/ta/Firefox%20117.0b3.dmg";
+      locale = "ta";
+      arch = "mac";
+      sha256 = "82b54e01513aa6b70c3825293586a5e1771aea5af70aa0159f350eff1f856aab";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/te/Firefox%20117.0b3.dmg";
+      locale = "te";
+      arch = "mac";
+      sha256 = "20deaec7afef800e7c49d70cda587fc7a17c40da41d56c0de6d82e31cb9184c1";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/tg/Firefox%20117.0b3.dmg";
+      locale = "tg";
+      arch = "mac";
+      sha256 = "f8caa642a03bab1da862b4e1e1a7980eae85378048bb4b5c932330eac015cf27";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/th/Firefox%20117.0b3.dmg";
+      locale = "th";
+      arch = "mac";
+      sha256 = "42d5f743d36eb49ae7a2177afb19bb60d793db1bab0fffd8540ca6536664d5bd";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/tl/Firefox%20117.0b3.dmg";
+      locale = "tl";
+      arch = "mac";
+      sha256 = "e5a18e30ecf069d0b6a0a5f17561d65e09f674a5e8af4e7bb8012884a450bd69";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/tr/Firefox%20117.0b3.dmg";
+      locale = "tr";
+      arch = "mac";
+      sha256 = "a7f5d5ec18af2d8d2e24cf0f9afada20cf3bb3ea37dbbd32e1444fa33dc28352";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/trs/Firefox%20117.0b3.dmg";
+      locale = "trs";
+      arch = "mac";
+      sha256 = "327a203048f433223bccdfffc5f0467e2290a7245b20ab36ebd780f5c6de6ff5";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/uk/Firefox%20117.0b3.dmg";
+      locale = "uk";
+      arch = "mac";
+      sha256 = "3680e545a85549abe7bf555496714d749148c845891d5d4e4455b6cbee0b4600";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/ur/Firefox%20117.0b3.dmg";
+      locale = "ur";
+      arch = "mac";
+      sha256 = "71c7d36fa8c54d05e5f7026c446d7f0a14e62e441b208e0acbe7ccab0ab72ff5";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/uz/Firefox%20117.0b3.dmg";
+      locale = "uz";
+      arch = "mac";
+      sha256 = "10389502378455b7e2151fdd17561db59da2c4c3b80138ea45b42ece239a4aaa";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/vi/Firefox%20117.0b3.dmg";
+      locale = "vi";
+      arch = "mac";
+      sha256 = "0e0a258dc75bd7baff06e50a627bf805bbf961835516c428c7f664713e5f90d2";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/xh/Firefox%20117.0b3.dmg";
+      locale = "xh";
+      arch = "mac";
+      sha256 = "db2b3b5976a52bc2bd1d79c433290c9e5da1c9d354bc981253b34e30013dee61";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/zh-CN/Firefox%20117.0b3.dmg";
+      locale = "zh-CN";
+      arch = "mac";
+      sha256 = "c1023657773b45f9427496117208cd9c57ada3c2a054774542e1ad4186474f8b";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/117.0b3/mac/zh-TW/Firefox%20117.0b3.dmg";
+      locale = "zh-TW";
+      arch = "mac";
+      sha256 = "5e9b1a574b4c2618ec23a5525737a0b189e6526c875130f4c1c72c25352e1f08";
+    }
     ];
 }
diff --git a/pkgs/applications/networking/browsers/firefox-bin/devedition_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/devedition_sources.nix
index 489ac12dcde8..6178aaf1ad83 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/devedition_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/devedition_sources.nix
@@ -1011,5 +1011,510 @@
       arch = "linux-i686";
       sha256 = "0372977c63a6360945ad0581abdd10e10435e016e09e61c0c24f5ce0a7b82f0d";
     }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/ach/Firefox%20117.0b3.dmg";
+      locale = "ach";
+      arch = "mac";
+      sha256 = "a1beb37d803cd1059502be99c90cfcc5d5898645306673a3e7808d09555b9104";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/af/Firefox%20117.0b3.dmg";
+      locale = "af";
+      arch = "mac";
+      sha256 = "87a823491d5d76a5e73b0fd176165ba4d1af1858e0daf3e609cdb7c30bc06059";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/an/Firefox%20117.0b3.dmg";
+      locale = "an";
+      arch = "mac";
+      sha256 = "904ef7b7c314d55243282b21d1c9ed67d73a2b01100feca3a49da36188d74ca6";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/ar/Firefox%20117.0b3.dmg";
+      locale = "ar";
+      arch = "mac";
+      sha256 = "1eefd7f54e3a8c84d3c8f4c9c712139744ab4a6dbe524a39c703eb79476ff537";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/ast/Firefox%20117.0b3.dmg";
+      locale = "ast";
+      arch = "mac";
+      sha256 = "a0a992da83553a145dccc8edff1fefa62d0d7fb6c6e5cf56ea2ada96702a4fc2";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/az/Firefox%20117.0b3.dmg";
+      locale = "az";
+      arch = "mac";
+      sha256 = "f9d37014707c2a2e6d639df0b74add0a3902889f98322c87f30599f53d001a8c";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/be/Firefox%20117.0b3.dmg";
+      locale = "be";
+      arch = "mac";
+      sha256 = "3a41d23c601e1a60b25c571fcbdf0edd2ba16305285b9d929a63c83b7160735e";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/bg/Firefox%20117.0b3.dmg";
+      locale = "bg";
+      arch = "mac";
+      sha256 = "6ecca7992d723dc493194e6788329daa78ec4155dbe2facf84c3dba09d58c6c1";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/bn/Firefox%20117.0b3.dmg";
+      locale = "bn";
+      arch = "mac";
+      sha256 = "f2bd5714cd57ac2179cbe770e9d6978691a1d3ba030b7d45fdf8a1e5ee4107fe";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/br/Firefox%20117.0b3.dmg";
+      locale = "br";
+      arch = "mac";
+      sha256 = "6e4d05b6202da8a496f59b6fe462f314a01f4d8666e0334a29b91e6314c0bbbe";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/bs/Firefox%20117.0b3.dmg";
+      locale = "bs";
+      arch = "mac";
+      sha256 = "85bbea09ff4a6b1947ea7c8861195832003ebc82c139d8c117a2df46e328aecd";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/ca-valencia/Firefox%20117.0b3.dmg";
+      locale = "ca-valencia";
+      arch = "mac";
+      sha256 = "a5f57b3b74c2d3d4b61ca5f5f26d1b77c9f7591de377dba5145560b33cc18508";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/ca/Firefox%20117.0b3.dmg";
+      locale = "ca";
+      arch = "mac";
+      sha256 = "a28b16f987f1a67d57198da575baffb00b5a58cb6f5a4cfb2c0c628ee8376210";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/cak/Firefox%20117.0b3.dmg";
+      locale = "cak";
+      arch = "mac";
+      sha256 = "fe6046d6569bc86a9089857adc6eaae52302cf8bb4535f92128c727225d2e9f2";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/cs/Firefox%20117.0b3.dmg";
+      locale = "cs";
+      arch = "mac";
+      sha256 = "13134fc73de273060f7c2b6ed3fb3e88403b7b6ad30b8441840887d9897a45f2";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/cy/Firefox%20117.0b3.dmg";
+      locale = "cy";
+      arch = "mac";
+      sha256 = "94497111575b3a7812592aa917617ef8f88838f165295fc2c74a76c612e3e999";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/da/Firefox%20117.0b3.dmg";
+      locale = "da";
+      arch = "mac";
+      sha256 = "64e278ccb9df504048e3ab5c4f8ae4dc16161a279dec97ed7d1785e5bb69c97d";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/de/Firefox%20117.0b3.dmg";
+      locale = "de";
+      arch = "mac";
+      sha256 = "7b7425ec60b05eb2b6f7256c8a20a1a844d0649c1ee4d0dcaf3da45a0d5c289d";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/dsb/Firefox%20117.0b3.dmg";
+      locale = "dsb";
+      arch = "mac";
+      sha256 = "da6b53fcaafdb4d1ce5f24947b2817107fa6f9fd5cb7a26c7e4bcd2ba11345bd";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/el/Firefox%20117.0b3.dmg";
+      locale = "el";
+      arch = "mac";
+      sha256 = "7911f04d97e8ffd75738dfa582253f8e88b281e80186a2c68efdfc39edd8eb8d";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/en-CA/Firefox%20117.0b3.dmg";
+      locale = "en-CA";
+      arch = "mac";
+      sha256 = "54be65db6a1f466c82f933a074c76a77a6f99eab50b4c28cfd472d47b99e9dbb";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/en-GB/Firefox%20117.0b3.dmg";
+      locale = "en-GB";
+      arch = "mac";
+      sha256 = "02f6f32b6bd23393d631b5576378851a7e512e21d76ad02903bd2a34c993087f";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/en-US/Firefox%20117.0b3.dmg";
+      locale = "en-US";
+      arch = "mac";
+      sha256 = "5e449d69dc43ecf1791c6f9360f98e857aed4fd5f50e0f601156c8bf73a53747";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/eo/Firefox%20117.0b3.dmg";
+      locale = "eo";
+      arch = "mac";
+      sha256 = "6fba602559138aaaaa3b506f36a5eba9989aa18ee5565aae13b9fca8ef69ad94";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/es-AR/Firefox%20117.0b3.dmg";
+      locale = "es-AR";
+      arch = "mac";
+      sha256 = "9f25a1f135f11906c515db61ade31af4af846bfde0f705a8c921166be9f12fca";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/es-CL/Firefox%20117.0b3.dmg";
+      locale = "es-CL";
+      arch = "mac";
+      sha256 = "8858a073e795271abf27ac2feff258a34240391bdcc86b8b36f67f5e7abce6f8";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/es-ES/Firefox%20117.0b3.dmg";
+      locale = "es-ES";
+      arch = "mac";
+      sha256 = "23abe0c0fe840066b5c46f5bfba4db8a73301582d3c589eac7309f6e1398c521";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/es-MX/Firefox%20117.0b3.dmg";
+      locale = "es-MX";
+      arch = "mac";
+      sha256 = "450e9a8dcaf0db85c849cbbb929cd4c13c34b7a33c2dc9264ab58636d03bd462";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/et/Firefox%20117.0b3.dmg";
+      locale = "et";
+      arch = "mac";
+      sha256 = "6f5dfb01c1c0c9f85546d0b1e9ee81e9300d96a3d5089c3d73eef5e87af3b574";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/eu/Firefox%20117.0b3.dmg";
+      locale = "eu";
+      arch = "mac";
+      sha256 = "e0047da0ac468c2564f12fb2bfac21f57cab50d73ee50ea1ed68b0bbe7573b6c";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/fa/Firefox%20117.0b3.dmg";
+      locale = "fa";
+      arch = "mac";
+      sha256 = "e1488cdbd9ac75513f3ba82859a5b119e493226a048fef0380680724d4aec5d4";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/ff/Firefox%20117.0b3.dmg";
+      locale = "ff";
+      arch = "mac";
+      sha256 = "a75282e71f7e4b7b39f86f52c79c5bb6f3c2707aa992f27b81fd4e8338823ea6";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/fi/Firefox%20117.0b3.dmg";
+      locale = "fi";
+      arch = "mac";
+      sha256 = "d3e2b69d2b8ce783b313716c58001478607976067fd00aa41665913065635d1e";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/fr/Firefox%20117.0b3.dmg";
+      locale = "fr";
+      arch = "mac";
+      sha256 = "4a3d3a952be338845408ded27456e8bf6bd8bad23096137c1e93f7b74ff2fe0c";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/fur/Firefox%20117.0b3.dmg";
+      locale = "fur";
+      arch = "mac";
+      sha256 = "973361577f69a4e5571fcc54d73ed019f196318a4c35c585e58ad7d5aacdc3b0";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/fy-NL/Firefox%20117.0b3.dmg";
+      locale = "fy-NL";
+      arch = "mac";
+      sha256 = "0eb620cd5ca3ad6d6e758535e1662998ede0be1c8a7974ab6004a60f40c48627";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/ga-IE/Firefox%20117.0b3.dmg";
+      locale = "ga-IE";
+      arch = "mac";
+      sha256 = "594cff7870b2ff9e536532b271af281c32c9e16293e3f484f02076c9dda51739";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/gd/Firefox%20117.0b3.dmg";
+      locale = "gd";
+      arch = "mac";
+      sha256 = "700c013003345a6d60bf7deb9a67bf78f11a615a70491b8c948326c79dea2d81";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/gl/Firefox%20117.0b3.dmg";
+      locale = "gl";
+      arch = "mac";
+      sha256 = "ce575c6e3572fdf42a0f3b4f655aecf2ee9398c89aee030e25505b28932fc833";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/gn/Firefox%20117.0b3.dmg";
+      locale = "gn";
+      arch = "mac";
+      sha256 = "1d5901f8acabc403cca98f4c39ae49acabf2b268971df9d2e37613638fa5d5d9";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/gu-IN/Firefox%20117.0b3.dmg";
+      locale = "gu-IN";
+      arch = "mac";
+      sha256 = "8060c3835d96967d25737fb5b2e48f69064bd3de71b3665aade33de2c41bc9c2";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/he/Firefox%20117.0b3.dmg";
+      locale = "he";
+      arch = "mac";
+      sha256 = "cd66254707c38c871c3cfbbff1973316ae6ad4fd0ddceee4c966fd308787af7e";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/hi-IN/Firefox%20117.0b3.dmg";
+      locale = "hi-IN";
+      arch = "mac";
+      sha256 = "6ce07782030f9fbb4e28425f5686afb9ec3c99b00718e034eefe6d4b407e8bc7";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/hr/Firefox%20117.0b3.dmg";
+      locale = "hr";
+      arch = "mac";
+      sha256 = "6d090549c0863bc3771d3f0ebed30a1351ba767a104ace6755c48b07d48b8aef";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/hsb/Firefox%20117.0b3.dmg";
+      locale = "hsb";
+      arch = "mac";
+      sha256 = "94b4a678c0fc91bc993dbef739d7ed9ee9b66704b472a9537622dbf6311be4ad";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/hu/Firefox%20117.0b3.dmg";
+      locale = "hu";
+      arch = "mac";
+      sha256 = "9b7f424f29f343cbe1e574543a67559592b7859f1d2c796d8b006cfcca9f17d6";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/hy-AM/Firefox%20117.0b3.dmg";
+      locale = "hy-AM";
+      arch = "mac";
+      sha256 = "a926c8269589451b1b70dd876c0b4f9ed7adf65f0c868785ee6b93efe652b057";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/ia/Firefox%20117.0b3.dmg";
+      locale = "ia";
+      arch = "mac";
+      sha256 = "2b1a3ded2ee54502502b6fedffeca78baee911b002fb47ce520f3897febbcfc4";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/id/Firefox%20117.0b3.dmg";
+      locale = "id";
+      arch = "mac";
+      sha256 = "1d84db6822154bdb8f8cd8833ac30d5dc9e089d2464488a04a98b395103621a6";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/is/Firefox%20117.0b3.dmg";
+      locale = "is";
+      arch = "mac";
+      sha256 = "10125d01b0646057241fe6c4983174f719d1351efc7af2dfc0d3a10236119fe5";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/it/Firefox%20117.0b3.dmg";
+      locale = "it";
+      arch = "mac";
+      sha256 = "a4a3426a2e7c7c522a85f8b35eeb4c5adacc43bcbc049707c42fe6cdd9e2f458";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/ja-JP-mac/Firefox%20117.0b3.dmg";
+      locale = "ja-JP-mac";
+      arch = "mac";
+      sha256 = "829ba0898a849d390fdf6827167eedfb2aa649e8dd1b34e2733a95e56b79ee7b";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/ka/Firefox%20117.0b3.dmg";
+      locale = "ka";
+      arch = "mac";
+      sha256 = "6bc3817ce4f35b90ee6b79b4244100a99f5459b136c70f97f1f71edd378bb38e";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/kab/Firefox%20117.0b3.dmg";
+      locale = "kab";
+      arch = "mac";
+      sha256 = "86285c27b014962a82cb44a41450590593af8b19c62e24d899d8b4c8547b0f19";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/kk/Firefox%20117.0b3.dmg";
+      locale = "kk";
+      arch = "mac";
+      sha256 = "1ac9dd24c4caa7f8810082413d2f5bcceba9f4277539a022da237f5a84c9c2b2";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/km/Firefox%20117.0b3.dmg";
+      locale = "km";
+      arch = "mac";
+      sha256 = "33b4b7029cd4a2ae656552774986248de59e9d16f8723108f4f235aa564f8f55";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/kn/Firefox%20117.0b3.dmg";
+      locale = "kn";
+      arch = "mac";
+      sha256 = "852773658f4c677a63da638f502a8417d1281c13bb4a7e53363fd36bf9f17316";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/ko/Firefox%20117.0b3.dmg";
+      locale = "ko";
+      arch = "mac";
+      sha256 = "70c9df99231274934d1a694b7bbb5b4ef79e3b8b4c7c599c09c930667bb9a368";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/lij/Firefox%20117.0b3.dmg";
+      locale = "lij";
+      arch = "mac";
+      sha256 = "9a267e0071888a635e01649f0dc00a5883531c4ad87c756820223551ce7060dd";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/lt/Firefox%20117.0b3.dmg";
+      locale = "lt";
+      arch = "mac";
+      sha256 = "4dc194ee7d334ecf40337540d6cef2f708d887cc8cf09e6f8f50c64becbb4675";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/lv/Firefox%20117.0b3.dmg";
+      locale = "lv";
+      arch = "mac";
+      sha256 = "7f3f5014bbd0d1623adf3028004ac1425b3af393fb7c1815761fbab8540c4b99";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/mk/Firefox%20117.0b3.dmg";
+      locale = "mk";
+      arch = "mac";
+      sha256 = "ea0509be4f20ba98756a9c50bc6ec739326ea35dfac2ecc629629df1afe74b4b";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/mr/Firefox%20117.0b3.dmg";
+      locale = "mr";
+      arch = "mac";
+      sha256 = "397589301fa9f14267d769553c4125f0192bc6e36ac3b5e851f9f5226fdd8f39";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/ms/Firefox%20117.0b3.dmg";
+      locale = "ms";
+      arch = "mac";
+      sha256 = "7f90bcb6b44d77bcb88adecf4f7826cdcb864759306b7931e6cceb12a4f61ad6";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/my/Firefox%20117.0b3.dmg";
+      locale = "my";
+      arch = "mac";
+      sha256 = "7723299a4fcb0f7e8e8ba2ff7607ee562b543e88e6d012d8053d9516a9e9a462";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/nb-NO/Firefox%20117.0b3.dmg";
+      locale = "nb-NO";
+      arch = "mac";
+      sha256 = "f4d78b1e1bfad8f9f454d451f277c5d9a79c61255a9fe503adc3b97af699b606";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/ne-NP/Firefox%20117.0b3.dmg";
+      locale = "ne-NP";
+      arch = "mac";
+      sha256 = "de3e9272e6b8c8204e40eb1564a6b3e79f157446d90e6dabda2579b899630598";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/nl/Firefox%20117.0b3.dmg";
+      locale = "nl";
+      arch = "mac";
+      sha256 = "efcbdf962a1b2f00f3a58abb2ad72b2bae18e9ef1e9f693793ae3eb48b15d6b1";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/nn-NO/Firefox%20117.0b3.dmg";
+      locale = "nn-NO";
+      arch = "mac";
+      sha256 = "b61b65943c1a7d401e2fec08849f8c594eec157e50e5427a85a1af438e4899d8";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/oc/Firefox%20117.0b3.dmg";
+      locale = "oc";
+      arch = "mac";
+      sha256 = "cb7b8c64148139c07d7f64638824f23e3d119f28782c01716b354051b4b61952";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/pa-IN/Firefox%20117.0b3.dmg";
+      locale = "pa-IN";
+      arch = "mac";
+      sha256 = "35f0a0fe71df6d352ef776ff98eb45ac6aaa003ecd9aecaad7438568b3ec061e";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/pl/Firefox%20117.0b3.dmg";
+      locale = "pl";
+      arch = "mac";
+      sha256 = "2c4a5c65a690925ef63b3aba876a87db0aceae20f0a362d38ebe0caf0aa90700";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/pt-BR/Firefox%20117.0b3.dmg";
+      locale = "pt-BR";
+      arch = "mac";
+      sha256 = "ca25017c0098e095b2ecc06e4129a28226815f13298852aa5fcc9ec509ceba23";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/pt-PT/Firefox%20117.0b3.dmg";
+      locale = "pt-PT";
+      arch = "mac";
+      sha256 = "42141bd5e24ef1db8d4e320be43c224860565b1997cf5a3a0a7e0fb7f7a65602";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/rm/Firefox%20117.0b3.dmg";
+      locale = "rm";
+      arch = "mac";
+      sha256 = "44f7d715d14dfac07881572d71c6bbe683a9c1fac03056fc39ba312be2dd7347";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/ro/Firefox%20117.0b3.dmg";
+      locale = "ro";
+      arch = "mac";
+      sha256 = "e0754d8091aa5b810723565891b597307cebe58136de9a6e4cb629679a8cbd4e";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/ru/Firefox%20117.0b3.dmg";
+      locale = "ru";
+      arch = "mac";
+      sha256 = "dc907fec452d7eab381b8e9bf08231e732e0d2f5170d505cce0b57c50e173813";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/sc/Firefox%20117.0b3.dmg";
+      locale = "sc";
+      arch = "mac";
+      sha256 = "8838f9166a19041571d6074cef7129819cfd408af015e11edb3d43b0e137ea0e";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/sco/Firefox%20117.0b3.dmg";
+      locale = "sco";
+      arch = "mac";
+      sha256 = "4b5936a4510e2a9242f02c63ec9ad2fdb93fdc07d965def8284ab8f6ce3d4a17";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/si/Firefox%20117.0b3.dmg";
+      locale = "si";
+      arch = "mac";
+      sha256 = "ef7163737e640441c0785cb353cb2cb0be99b145596e6c58b448028f4aed9152";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/sk/Firefox%20117.0b3.dmg";
+      locale = "sk";
+      arch = "mac";
+      sha256 = "3e2d965ef473f415fa484d60b4726793789f6b6638901226cc91eb71dea2a53b";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/sl/Firefox%20117.0b3.dmg";
+      locale = "sl";
+      arch = "mac";
+      sha256 = "d309a61e986a104b65ee7501d7af3ecd2a154059606b3ac950c208d72c868ee9";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/son/Firefox%20117.0b3.dmg";
+      locale = "son";
+      arch = "mac";
+      sha256 = "9d9d6fcedbe32b63efba7553007b38e4bd0a7ccce5aa28d1cc127ada8eaa28f4";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/sq/Firefox%20117.0b3.dmg";
+      locale = "sq";
+      arch = "mac";
+      sha256 = "cd1fc61cb3e01ee3e74294a3c206b87f6bf56a8182a8e79a544480baea04c4da";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/sr/Firefox%20117.0b3.dmg";
+      locale = "sr";
+      arch = "mac";
+      sha256 = "a30ba752d01d4036845868f0bf4bd7917f3694b44bc04994104664eb52696cce";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/sv-SE/Firefox%20117.0b3.dmg";
+      locale = "sv-SE";
+      arch = "mac";
+      sha256 = "19f05c36d9d79c7fd46642a3e1a3f0bb745517bd7d8e4eb8fae59bbf03636a77";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/szl/Firefox%20117.0b3.dmg";
+      locale = "szl";
+      arch = "mac";
+      sha256 = "4113a2fe9f7972d62828f357c6ad39d405ffbd62592257e2be5725105c314dcd";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/ta/Firefox%20117.0b3.dmg";
+      locale = "ta";
+      arch = "mac";
+      sha256 = "a2302a0abb25f367bab4d2f20dc43cca081386a2e99f0e387526e2b70d9434de";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/te/Firefox%20117.0b3.dmg";
+      locale = "te";
+      arch = "mac";
+      sha256 = "15c1d751dd605284f660fe6908735d9d535932efd30cf1fdaf72a57938220259";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/tg/Firefox%20117.0b3.dmg";
+      locale = "tg";
+      arch = "mac";
+      sha256 = "d7852a441464cb281953a5a1714a2ec9d185a2a383b6bbcb3b467a4a5ba410a0";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/th/Firefox%20117.0b3.dmg";
+      locale = "th";
+      arch = "mac";
+      sha256 = "3e1211f497c1d236f02a76585c2e43787a403ed58dd53c9bfb78f3744c36116a";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/tl/Firefox%20117.0b3.dmg";
+      locale = "tl";
+      arch = "mac";
+      sha256 = "c0656f0ee4c05679a7f78ceecffa3aa4eca93f7e33364bb45eccb49ef862c50b";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/tr/Firefox%20117.0b3.dmg";
+      locale = "tr";
+      arch = "mac";
+      sha256 = "0f8f53be5567a6b51fc1807f592dd963c63face617ad42b44b595a355bc646f4";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/trs/Firefox%20117.0b3.dmg";
+      locale = "trs";
+      arch = "mac";
+      sha256 = "4b2a08426f88d2028243b4d7fe25404aaada8458a5ee38e6f97032e8851eb594";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/uk/Firefox%20117.0b3.dmg";
+      locale = "uk";
+      arch = "mac";
+      sha256 = "0f7df24ef333622612f27718dbc8e33a5a71b0a76869027895f72e1fc684721a";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/ur/Firefox%20117.0b3.dmg";
+      locale = "ur";
+      arch = "mac";
+      sha256 = "192dd20b343ad023614fe8ad19c0a168a2ace7a7993194dcf81ea1892f52164c";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/uz/Firefox%20117.0b3.dmg";
+      locale = "uz";
+      arch = "mac";
+      sha256 = "7b98fd3b2d7c08869b5ab86ea3376d5ffc0d68b2dc57da170e68ca711d4bc450";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/vi/Firefox%20117.0b3.dmg";
+      locale = "vi";
+      arch = "mac";
+      sha256 = "c989cb94d55f801b79902825e10914bd53b88f4136eb3edb0b59b17b394280e7";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/xh/Firefox%20117.0b3.dmg";
+      locale = "xh";
+      arch = "mac";
+      sha256 = "17c68ee6fa60d861acb4fbb316903ef5a700b2cde4e907999506cb7da7d38e80";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/zh-CN/Firefox%20117.0b3.dmg";
+      locale = "zh-CN";
+      arch = "mac";
+      sha256 = "53698de5f28aeb6cdcd1734fc2833e56d491a6104716f8279d3d26ec476d224d";
+    }
+    { url = "https://archive.mozilla.org/pub/devedition/releases/117.0b3/mac/zh-TW/Firefox%20117.0b3.dmg";
+      locale = "zh-TW";
+      arch = "mac";
+      sha256 = "cb3297651163e8bfd59c9640a093013141df7f4db0391696148b439f8a64aab5";
+    }
     ];
 }
