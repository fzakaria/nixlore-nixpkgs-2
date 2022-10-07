From: "Michael Hoang" <enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] firefox-bin: add Mac sources
Date: Fri, 07 Oct 2022 09:44:16 +0000
Message-ID: <194908.patch.4edf7ae5d0e9@nixpkgs.nixlore.dev>
In-Reply-To: <194908@nixpkgs.nixlore.dev>
References: <194908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194908/commits/4edf7ae5d0e93ca36e247f6fa91de90334d3c1d8
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../browsers/firefox-bin/release_sources.nix  | 505 ++++++++++++++++++
 1 file changed, 505 insertions(+)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
index 94f527b8bbd2..9fcc9fb7c86b 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/release_sources.nix
@@ -1011,5 +1011,510 @@
       arch = "linux-i686";
       sha256 = "a5dc2305a95d58587ae9afb2a26770b663d078995fafabaf54e502fdd276dc8a";
     }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/ach/Firefox%20116.0.1.dmg";
+      locale = "ach";
+      arch = "mac";
+      sha256 = "453aef8e34ae6b066991d7d684c50c4316d904c0c97dc867251e9f4223ad4342";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/af/Firefox%20116.0.1.dmg";
+      locale = "af";
+      arch = "mac";
+      sha256 = "6289ee0fe70e4d79d68e2d3a726603d18ae25df9ed876f745816735842badae0";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/an/Firefox%20116.0.1.dmg";
+      locale = "an";
+      arch = "mac";
+      sha256 = "38a1cbcc6ed7cc36673a83302465b518b782b46c4716584ddc9a7873ffe47f90";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/ar/Firefox%20116.0.1.dmg";
+      locale = "ar";
+      arch = "mac";
+      sha256 = "9e56f2b4abb96f9c5f57895d58b4f0bb8939d3ab915a3359f4d47dd277729c1d";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/ast/Firefox%20116.0.1.dmg";
+      locale = "ast";
+      arch = "mac";
+      sha256 = "89333cbf1cfe56eacf24843af74ff32ad9afd96af64001d6b3394b84a153e5e7";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/az/Firefox%20116.0.1.dmg";
+      locale = "az";
+      arch = "mac";
+      sha256 = "1881cf173fbad60f5bea3372df14b682b8b4e8e0ad7c794c9c3dbf52586873c4";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/be/Firefox%20116.0.1.dmg";
+      locale = "be";
+      arch = "mac";
+      sha256 = "2c82040cc2e0e2efb1d44eb6443d5ddb2cf5987408c4d16452d34cf65990a5b0";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/bg/Firefox%20116.0.1.dmg";
+      locale = "bg";
+      arch = "mac";
+      sha256 = "26eb150b9fcb9c0a00ba52dbaa7b2e56f30262b4a32f8e6c48759d6ec2ddd291";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/bn/Firefox%20116.0.1.dmg";
+      locale = "bn";
+      arch = "mac";
+      sha256 = "cfdfde7973998e52167253c3a7a68c3743bb0c16397d1f92880e4d32247ab36e";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/br/Firefox%20116.0.1.dmg";
+      locale = "br";
+      arch = "mac";
+      sha256 = "35b98b628337312760e72cdf1c82ce2d8168c09cf64ee529f1f0ee235757f4ea";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/bs/Firefox%20116.0.1.dmg";
+      locale = "bs";
+      arch = "mac";
+      sha256 = "4a19819f9a94ea85a1f8ff3f6634b57b4099e91369ef341c2ede376ad7f2442f";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/ca-valencia/Firefox%20116.0.1.dmg";
+      locale = "ca-valencia";
+      arch = "mac";
+      sha256 = "9f31731200bb9f0f28efe25c9a6515f820c0e7e1492599bbe477f57d0d880c1b";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/ca/Firefox%20116.0.1.dmg";
+      locale = "ca";
+      arch = "mac";
+      sha256 = "e9ca3053a959b97cf1b23f25f4467a033ab120b803a071280d1d63c831c6470c";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/cak/Firefox%20116.0.1.dmg";
+      locale = "cak";
+      arch = "mac";
+      sha256 = "b765c86cd33cf5783d1e53f72dd01a4ca08a94fb9dfdd916e66ed564c3223398";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/cs/Firefox%20116.0.1.dmg";
+      locale = "cs";
+      arch = "mac";
+      sha256 = "87105dcac4a40ed40ca6bd98616a804ac818ad5c64660ccb4f93ab72ca8a6d2a";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/cy/Firefox%20116.0.1.dmg";
+      locale = "cy";
+      arch = "mac";
+      sha256 = "ef09d316dc4ed66c5b309dd23dfc475eed52e24adab3bda829bbd266a2310b30";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/da/Firefox%20116.0.1.dmg";
+      locale = "da";
+      arch = "mac";
+      sha256 = "ddfd69b5f100a28b15923c84d09c8a1cccfa14ac4cb4049928735d3b17104a93";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/de/Firefox%20116.0.1.dmg";
+      locale = "de";
+      arch = "mac";
+      sha256 = "b388f4df0094c36ec007d0fa944c48774e5555d0a1c63c4ec78060497ab7af1f";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/dsb/Firefox%20116.0.1.dmg";
+      locale = "dsb";
+      arch = "mac";
+      sha256 = "2489cbea67b88e55ce9556eacf684d6b54097ce21c6f3431f94ab03e41a9dc8a";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/el/Firefox%20116.0.1.dmg";
+      locale = "el";
+      arch = "mac";
+      sha256 = "3e75df9ad196a946466ae736565ea03f794029fe6d6652520a5f3a6016a025d3";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/en-CA/Firefox%20116.0.1.dmg";
+      locale = "en-CA";
+      arch = "mac";
+      sha256 = "d30b7d1cea622bdffb600f38cb89a3d83c2e11853a452141cb2f2de88ab04ad3";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/en-GB/Firefox%20116.0.1.dmg";
+      locale = "en-GB";
+      arch = "mac";
+      sha256 = "ee4d80a50a8511180edfcd41a277f5754cfc7e9fe0c6a1b5d49c996ef7cfe564";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/en-US/Firefox%20116.0.1.dmg";
+      locale = "en-US";
+      arch = "mac";
+      sha256 = "16f882dff0b4197904875a2a9f1770ee1c02b74d069980ef1df358851d09ddfd";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/eo/Firefox%20116.0.1.dmg";
+      locale = "eo";
+      arch = "mac";
+      sha256 = "16cee77b8c76ee67db5d697e7ad0230a0c0882c833298a2b428bbe5ef8c64fd9";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/es-AR/Firefox%20116.0.1.dmg";
+      locale = "es-AR";
+      arch = "mac";
+      sha256 = "37d5372a7aa7ce15be2fe2d2b78149abdcdca5d4d30fd43488748997a467e523";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/es-CL/Firefox%20116.0.1.dmg";
+      locale = "es-CL";
+      arch = "mac";
+      sha256 = "075db483e5d74a48467955d7dc4e237dd9ca22ee6344f27f1e656fd2cc9e6db6";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/es-ES/Firefox%20116.0.1.dmg";
+      locale = "es-ES";
+      arch = "mac";
+      sha256 = "d320bba412e7cde038f4924cf9ce41d69f2d31803f4aab554a74e591207990f2";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/es-MX/Firefox%20116.0.1.dmg";
+      locale = "es-MX";
+      arch = "mac";
+      sha256 = "47c4ecdc8c787339a4305725ab25ac92f7220e408577e8737ba2ca6e0bbef3ce";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/et/Firefox%20116.0.1.dmg";
+      locale = "et";
+      arch = "mac";
+      sha256 = "11fcf735ad85b2e443bae53e3ae922ec3d2b5307342adaed2e3cf9fefecf7399";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/eu/Firefox%20116.0.1.dmg";
+      locale = "eu";
+      arch = "mac";
+      sha256 = "6d2fd140cd54b55025a912580f13cb751212b9feb67806c47dd87648873ce148";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/fa/Firefox%20116.0.1.dmg";
+      locale = "fa";
+      arch = "mac";
+      sha256 = "013cbced739553b12feada6b08b3e21b29670543568efa6bba5a0f560a43fd31";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/ff/Firefox%20116.0.1.dmg";
+      locale = "ff";
+      arch = "mac";
+      sha256 = "6a1d9e36bb0a5c189a7ab2bc74a8711339e9d3e420532c2f53d9344642345e2a";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/fi/Firefox%20116.0.1.dmg";
+      locale = "fi";
+      arch = "mac";
+      sha256 = "9ba27c620c4ab641e22e45e541ddf25ef722076b2eb8182ef23744b4f67b29c6";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/fr/Firefox%20116.0.1.dmg";
+      locale = "fr";
+      arch = "mac";
+      sha256 = "a5326d1c2ee6fe4dc334bcb4083aa513a497566a5e488d2ebaee4c82408ba530";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/fur/Firefox%20116.0.1.dmg";
+      locale = "fur";
+      arch = "mac";
+      sha256 = "258e9619d2916d06460215eb815dd5cac435b2bfd2cdbe2d36c9ec8e69448460";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/fy-NL/Firefox%20116.0.1.dmg";
+      locale = "fy-NL";
+      arch = "mac";
+      sha256 = "b9fb7e7010b8f12bcaef3618864ced301a461b9bf5511d5e3150b5d7296b3d94";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/ga-IE/Firefox%20116.0.1.dmg";
+      locale = "ga-IE";
+      arch = "mac";
+      sha256 = "2baceeb2788388c5268c7560f7d66d7287388ddbb4149273baf1b0106526cba6";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/gd/Firefox%20116.0.1.dmg";
+      locale = "gd";
+      arch = "mac";
+      sha256 = "253cc51c5121337386ec8897678efa689e8679ff82725dfb7ae7b531c0913065";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/gl/Firefox%20116.0.1.dmg";
+      locale = "gl";
+      arch = "mac";
+      sha256 = "1ec6c915c9d6584ba8692fd3a2dadb54bb85fbcd7d5fef53dae8271165bb0061";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/gn/Firefox%20116.0.1.dmg";
+      locale = "gn";
+      arch = "mac";
+      sha256 = "47517b9d6b03523433d0054e3ec909ee08d2205b641e23de2ca45e3fddca48da";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/gu-IN/Firefox%20116.0.1.dmg";
+      locale = "gu-IN";
+      arch = "mac";
+      sha256 = "a67e35349355dc23b536d0b261e45c58601f58d4597eca182e87531db08251ab";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/he/Firefox%20116.0.1.dmg";
+      locale = "he";
+      arch = "mac";
+      sha256 = "2058cd7f4ba38db8e226477e75d57e5ba9394862a52dd31a538c98567823f808";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/hi-IN/Firefox%20116.0.1.dmg";
+      locale = "hi-IN";
+      arch = "mac";
+      sha256 = "9eda392d571a4b30f055d92489cb4d4a8a77a8c7ea428e5da57fa3c7d0a44f2e";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/hr/Firefox%20116.0.1.dmg";
+      locale = "hr";
+      arch = "mac";
+      sha256 = "90658d69463f6b9f0404f0f04fe7c34dc90a976b30a834326d60e0ce2767e9b6";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/hsb/Firefox%20116.0.1.dmg";
+      locale = "hsb";
+      arch = "mac";
+      sha256 = "052df0bc7b9195a85a78022c85b4a72dabe4c23a5c6a2730c9484e0933d82ba1";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/hu/Firefox%20116.0.1.dmg";
+      locale = "hu";
+      arch = "mac";
+      sha256 = "aeb27008eeaf52d0807a9c1d2130343fd0df66146c991136283797081cb85d2a";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/hy-AM/Firefox%20116.0.1.dmg";
+      locale = "hy-AM";
+      arch = "mac";
+      sha256 = "a1e86580e6552d96165e33ce9ae56998ca5dcb3d711b96098842a28b300024d6";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/ia/Firefox%20116.0.1.dmg";
+      locale = "ia";
+      arch = "mac";
+      sha256 = "31b0c37be19c2f30edb38141383f92f0d0ad683d508a668ecffca8b2133b6ad7";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/id/Firefox%20116.0.1.dmg";
+      locale = "id";
+      arch = "mac";
+      sha256 = "4afb1b45ea57d1ccbcb16344c56322254797f682d441bfee7af4be52d1ab8e86";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/is/Firefox%20116.0.1.dmg";
+      locale = "is";
+      arch = "mac";
+      sha256 = "2e2dde338006a324f0107521299618c69193b820b815b21f680e1b47d611f497";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/it/Firefox%20116.0.1.dmg";
+      locale = "it";
+      arch = "mac";
+      sha256 = "7fcd1b26934d7de43046eac1043cc8b67e21f86cbe7f7abc166be4eae3de026c";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/ja-JP-mac/Firefox%20116.0.1.dmg";
+      locale = "ja-JP-mac";
+      arch = "mac";
+      sha256 = "5054937b6dc7612628e8dcc32f21a83f5bfbdbebe40e84b7e457fc2215edea48";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/ka/Firefox%20116.0.1.dmg";
+      locale = "ka";
+      arch = "mac";
+      sha256 = "d10ab367c7bc6d201ebc63ed8da02a73ff7903e5e99b2cbc710ec7110b6d53fe";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/kab/Firefox%20116.0.1.dmg";
+      locale = "kab";
+      arch = "mac";
+      sha256 = "bbe9cecc7be85ee477eb4449e228cf042d2bb2caeeb58e31f35cad607ca51107";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/kk/Firefox%20116.0.1.dmg";
+      locale = "kk";
+      arch = "mac";
+      sha256 = "fa9281f7ad60cb91e6edbe6a7b5d0ea39dd033f7fc0afeaba415a9c907039947";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/km/Firefox%20116.0.1.dmg";
+      locale = "km";
+      arch = "mac";
+      sha256 = "8a9edc2a6e057113b075cb9d3347d4cea5c1fe02e6a4f0f13b2599c20331ec23";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/kn/Firefox%20116.0.1.dmg";
+      locale = "kn";
+      arch = "mac";
+      sha256 = "21c02afe13c222bef1ca5b89b6b09341e70907abd44294693820168f634d0f87";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/ko/Firefox%20116.0.1.dmg";
+      locale = "ko";
+      arch = "mac";
+      sha256 = "24fffd53f3c32a4411a0f98d8a3767aa8430dbc90f8623ed95d9bbdf88a99f43";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/lij/Firefox%20116.0.1.dmg";
+      locale = "lij";
+      arch = "mac";
+      sha256 = "dd6c671a702b1ccca91af1ab45657eeceb1672fa6a9c6580589f064783efd7d1";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/lt/Firefox%20116.0.1.dmg";
+      locale = "lt";
+      arch = "mac";
+      sha256 = "8557b59959cff430926f3161b179b7974c15a97d6152685aa09050cd1a5978d3";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/lv/Firefox%20116.0.1.dmg";
+      locale = "lv";
+      arch = "mac";
+      sha256 = "e3c2a62177137f8ede72a79bcb475d81d8a6420de4331de997a9bc53b1c106d1";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/mk/Firefox%20116.0.1.dmg";
+      locale = "mk";
+      arch = "mac";
+      sha256 = "35ef461331ee4202b6073776020e5eb3cb30116144c3ae44ade103d2a908605c";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/mr/Firefox%20116.0.1.dmg";
+      locale = "mr";
+      arch = "mac";
+      sha256 = "1f275ae65a0d737020e2ffbcf80a7fb7991d38b847e2be76d5366afaddfe1356";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/ms/Firefox%20116.0.1.dmg";
+      locale = "ms";
+      arch = "mac";
+      sha256 = "3af0195bfc49c019634b2ec7feec81d0a32c7c9a10e375e90dedc96a357f3868";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/my/Firefox%20116.0.1.dmg";
+      locale = "my";
+      arch = "mac";
+      sha256 = "bdff156bc007be171753b4677d6b43e4d25d5c0774b02c2475d554bcde69db24";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/nb-NO/Firefox%20116.0.1.dmg";
+      locale = "nb-NO";
+      arch = "mac";
+      sha256 = "c25eecdb2d737e73e20ccc01d2f5079d9163ab4435f292d244ebce6f072db96d";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/ne-NP/Firefox%20116.0.1.dmg";
+      locale = "ne-NP";
+      arch = "mac";
+      sha256 = "09b6fe77408e2c2be81cab593a71be78b7879d2ded3553ef5b01b54ad0cb88b1";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/nl/Firefox%20116.0.1.dmg";
+      locale = "nl";
+      arch = "mac";
+      sha256 = "f1d9538cf63db60622c6ae3f1d8209668f7876f306d5c7982dfa415abba63acf";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/nn-NO/Firefox%20116.0.1.dmg";
+      locale = "nn-NO";
+      arch = "mac";
+      sha256 = "7f5e0755c2eba674faba8b9c08bd0b0c4dd33d09f1791c7a0e89f32c3a74af8c";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/oc/Firefox%20116.0.1.dmg";
+      locale = "oc";
+      arch = "mac";
+      sha256 = "44020428c34162c755d7c7641086d55fdf3c187b0f169b978e973ea7c9a76945";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/pa-IN/Firefox%20116.0.1.dmg";
+      locale = "pa-IN";
+      arch = "mac";
+      sha256 = "c70d2a7af4237f33fe7ad135a043d0fef3df49bf8b06251f0342e10e52eacfcd";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/pl/Firefox%20116.0.1.dmg";
+      locale = "pl";
+      arch = "mac";
+      sha256 = "a3b75acdfcd92a9a8ee7b229400d12e617926eb8b40b8f64abfd4bb8c08fe81e";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/pt-BR/Firefox%20116.0.1.dmg";
+      locale = "pt-BR";
+      arch = "mac";
+      sha256 = "e712e9a53fc9aa35995132cc0807e6c36b8f5513db74bcf4f327ed875d4d8e8c";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/pt-PT/Firefox%20116.0.1.dmg";
+      locale = "pt-PT";
+      arch = "mac";
+      sha256 = "38166ccefe40e823bc58f3ee20338dfd35ec370268774caa3038895e3eb0a007";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/rm/Firefox%20116.0.1.dmg";
+      locale = "rm";
+      arch = "mac";
+      sha256 = "24215fc501324b4119b7d123bc31e31cc0d55a0faf2244ad3f2c3b3f5643cc4a";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/ro/Firefox%20116.0.1.dmg";
+      locale = "ro";
+      arch = "mac";
+      sha256 = "9354fe99067c13d557ff6f07913fbf231881cedd813b05ce9729550a5d17cc50";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/ru/Firefox%20116.0.1.dmg";
+      locale = "ru";
+      arch = "mac";
+      sha256 = "62fbc37353471b107a30f1a5b0483fcacf816ddead1d4a766acab134ab93d0b3";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/sc/Firefox%20116.0.1.dmg";
+      locale = "sc";
+      arch = "mac";
+      sha256 = "1d1d56e849b34aa519ad94c1b8066b2f5b6f8d324ae7ebb6584f3a6d408d1f66";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/sco/Firefox%20116.0.1.dmg";
+      locale = "sco";
+      arch = "mac";
+      sha256 = "c7ab93f83c4878989b8baeff0ae93592de06861ed247fee40cc72f19c64e31ea";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/si/Firefox%20116.0.1.dmg";
+      locale = "si";
+      arch = "mac";
+      sha256 = "144927c1318d9125ff253cf926f62f1d37928ee694b15e7d35d4536cffe5eee3";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/sk/Firefox%20116.0.1.dmg";
+      locale = "sk";
+      arch = "mac";
+      sha256 = "96daf2bb4c1a781ccb34786f602d0f32e5e83927cdc9e4e25e60386d37a7b803";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/sl/Firefox%20116.0.1.dmg";
+      locale = "sl";
+      arch = "mac";
+      sha256 = "122af314d6616ac1ea4b741f79d85745e678aee414e1fec80bb93fcb2bddbeaa";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/son/Firefox%20116.0.1.dmg";
+      locale = "son";
+      arch = "mac";
+      sha256 = "a7173b5d13dfe07a2256f111ac23ec55f876c3f429210bf5132ff69b220458ce";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/sq/Firefox%20116.0.1.dmg";
+      locale = "sq";
+      arch = "mac";
+      sha256 = "fd335161bd3f8c2e117cc4ab58982456adf9f520b631f74094c2c53452bb8696";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/sr/Firefox%20116.0.1.dmg";
+      locale = "sr";
+      arch = "mac";
+      sha256 = "2fdde90f03108d59e2caecc58345dbb2b5b7759948379bf9cb0b666ec6014bda";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/sv-SE/Firefox%20116.0.1.dmg";
+      locale = "sv-SE";
+      arch = "mac";
+      sha256 = "053c08dd29c37f312fbc3013717b4c267a458c16957126461466d8e5360c9618";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/szl/Firefox%20116.0.1.dmg";
+      locale = "szl";
+      arch = "mac";
+      sha256 = "15771119d236771bd77b522753bb1b90d58c8d8114f0c412bfc2fef5624715fc";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/ta/Firefox%20116.0.1.dmg";
+      locale = "ta";
+      arch = "mac";
+      sha256 = "9f6faca1ec1f6856ed754f94749377e471bf31cec2042137ab67ff70b499741e";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/te/Firefox%20116.0.1.dmg";
+      locale = "te";
+      arch = "mac";
+      sha256 = "4bcb07aebfccf2afdd0871b1c0f647d4a69dce652d8c9f326a3fe200dcacc0e3";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/tg/Firefox%20116.0.1.dmg";
+      locale = "tg";
+      arch = "mac";
+      sha256 = "b1a515d038c7e79ddcf00081f0f12dbdcb39dfbbcb6b49fe5c22d6051694cf8d";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/th/Firefox%20116.0.1.dmg";
+      locale = "th";
+      arch = "mac";
+      sha256 = "da21e4d20811ac3329a16d64a5016f3150577a88c41f0a4e8a1571f0e074a623";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/tl/Firefox%20116.0.1.dmg";
+      locale = "tl";
+      arch = "mac";
+      sha256 = "df26d16f0ee68da660b8224d532b756599edf81116b14081320be71a2f1f4c99";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/tr/Firefox%20116.0.1.dmg";
+      locale = "tr";
+      arch = "mac";
+      sha256 = "b3c50b55a0eea63e277634d36cd97948d91e4fbeb65001920de9d7e4ae8eb330";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/trs/Firefox%20116.0.1.dmg";
+      locale = "trs";
+      arch = "mac";
+      sha256 = "1951bbfa16a4562b524d416333de28488d19a8b732694aa61c028f497a232698";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/uk/Firefox%20116.0.1.dmg";
+      locale = "uk";
+      arch = "mac";
+      sha256 = "0fe8d93c26cd223b0e0ee517884c085b02eedeb18440f021093a5c28dc09489c";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/ur/Firefox%20116.0.1.dmg";
+      locale = "ur";
+      arch = "mac";
+      sha256 = "b13ac0379c701b82f7ad6e4706ea9d2cf49c711a0c100e171d3638b9b5e3cb38";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/uz/Firefox%20116.0.1.dmg";
+      locale = "uz";
+      arch = "mac";
+      sha256 = "28de639996ff5b361320efab17a4f729817f0087b41371f05b97246e61083bd8";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/vi/Firefox%20116.0.1.dmg";
+      locale = "vi";
+      arch = "mac";
+      sha256 = "ee31bca70f4a7b2eedc7ac468690426e5da03b22c464a71907b4f3100db35d7d";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/xh/Firefox%20116.0.1.dmg";
+      locale = "xh";
+      arch = "mac";
+      sha256 = "aaba4c523c8a3499b6b13c189b92e3129f37bb3b211e43d650dbe7007f58eb1f";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/zh-CN/Firefox%20116.0.1.dmg";
+      locale = "zh-CN";
+      arch = "mac";
+      sha256 = "a074157a2f918fd5b9366ef66786bfdf38ae169f36e2c3c651a8d09034ca909e";
+    }
+    { url = "https://archive.mozilla.org/pub/firefox/releases/116.0.1/mac/zh-TW/Firefox%20116.0.1.dmg";
+      locale = "zh-TW";
+      arch = "mac";
+      sha256 = "706e79450bbee530caa2660cc4d6b673495f0a687839db266bf077dd3a3400d2";
+    }
     ];
 }
