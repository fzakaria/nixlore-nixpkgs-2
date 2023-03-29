From: "Yurii Matsiuk" <24990891+ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: 408.0.1 -> 424.0.0
Date: Wed, 29 Mar 2023 15:22:59 +0000
Message-ID: <223763.patch.4f3687cd3d03@nixpkgs.nixlore.dev>
In-Reply-To: <223763@nixpkgs.nixlore.dev>
References: <223763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223763/commits/4f3687cd3d03e0c0a81d8a82fd87c5c73ad1c2a2
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../admin/google-cloud-sdk/components.json    | 1312 +++++++++--------
 pkgs/tools/admin/google-cloud-sdk/data.nix    |   22 +-
 pkgs/tools/admin/google-cloud-sdk/update.sh   |    2 +-
 3 files changed, 699 insertions(+), 637 deletions(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/components.json b/pkgs/tools/admin/google-cloud-sdk/components.json
index 0bd9ab56fadd..b05c0f74011f 100644
--- a/pkgs/tools/admin/google-cloud-sdk/components.json
+++ b/pkgs/tools/admin/google-cloud-sdk/components.json
@@ -5,7 +5,7 @@
         "checksum": "5a65179c291bc480696ca323d2f8c4874985458303eff8f233e16cdca4e88e6f",
         "contents_checksum": "038c999c7a7d70d5133eab7dc5868c4c3d0358431dad250f9833306af63016c8",
         "size": 800,
-        "source": "components/google-cloud-sdk-alpha-20221101212107.tar.gz",
+        "source": "components/google-cloud-sdk-alpha-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -22,8 +22,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20221101212107,
-        "version_string": "2022.11.01"
+        "build_number": 20230324213959,
+        "version_string": "2023.03.24"
       }
     },
     {
@@ -258,15 +258,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.2.30"
+        "version_string": "0.2.35"
       }
     },
     {
       "data": {
-        "checksum": "82eb01da605b91f643bb17553409f06dc7c023794e2819669c2aa33fb9ee1c6e",
-        "contents_checksum": "26a95655803113df97319c491b7fb48b32a925fc5ac6fb904101537bff3eab2c",
-        "size": 39715993,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-arm-20221017194419.tar.gz",
+        "checksum": "cd73f7e6ace652d30f659a3c6ac8fff68a46ecd29063866fe3a671f1c38b0a4f",
+        "contents_checksum": "fec54314ed5717b286bdacb8b775bbe0d1c85e104441877b15cb71630b065f6e",
+        "size": 69503906,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-arm-20230213205029.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -290,8 +290,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221017194419,
-        "version_string": "0.2.30"
+        "build_number": 20230213205029,
+        "version_string": "0.2.35"
       }
     },
     {
@@ -329,10 +329,10 @@
     },
     {
       "data": {
-        "checksum": "3f3f6a7ce1410149e4ce5e9fc2807facd61a5574e810d3699fa679cf9e28ea0c",
-        "contents_checksum": "da064899dc4c6afbbe8ad411ad8869ad2e8f1dd3187f528cb04eefe46a27d1ee",
-        "size": 41268064,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-x86_64-20221017194419.tar.gz",
+        "checksum": "af4420a00e5df7152c52d9ec8eecd3b9b81ad27bfcf051a05da81cfc0859d728",
+        "contents_checksum": "8453e52c280a0164cfa3101ef82e429f50890cb8a399df669b8b05af10e32725",
+        "size": 72623902,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-x86_64-20230213205029.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -356,16 +356,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221017194419,
-        "version_string": "0.2.30"
+        "build_number": 20230213205029,
+        "version_string": "0.2.35"
       }
     },
     {
       "data": {
-        "checksum": "a54b46bb0c667de3fd1d04dd4b6c4792f12fdbc9b3ffe669447a43b13beca3d4",
-        "contents_checksum": "6688272d10a9df1d8095350aace41e18841a80bd95c4bfe57ec72a7515e84170",
-        "size": 38141760,
-        "source": "components/google-cloud-sdk-anthoscli-linux-arm-20221017194419.tar.gz",
+        "checksum": "f58347287688be7b0211691e55efa9ba51174c33b706e778d63fb555df740216",
+        "contents_checksum": "a3e5f9678e5e9aacf43a8895762b874c895d2a02dbef3a3761a16af014477271",
+        "size": 66574923,
+        "source": "components/google-cloud-sdk-anthoscli-linux-arm-20230213205029.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -389,16 +389,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221017194419,
-        "version_string": "0.2.30"
+        "build_number": 20230213205029,
+        "version_string": "0.2.35"
       }
     },
     {
       "data": {
-        "checksum": "f830b195ca42d8cb36881ce9f7162ce95ad87d2e0bf6e4814c8159fe53e2890b",
-        "contents_checksum": "f015fc491a39e54d2d925b84f82ef1bdcf5c2addb3418b257ad39ce46f8861ea",
-        "size": 39158342,
-        "source": "components/google-cloud-sdk-anthoscli-linux-x86-20221017194419.tar.gz",
+        "checksum": "0ff7482c86a97f05b601569083c1413509857b4d356067007f4f860fb9dd6155",
+        "contents_checksum": "572ebf1447edfdd7aa08cbd0cbee4b3710ccfab6189ef2c6e2b6c2dad117d8e5",
+        "size": 67367245,
+        "source": "components/google-cloud-sdk-anthoscli-linux-x86-20230213205029.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -422,16 +422,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221017194419,
-        "version_string": "0.2.30"
+        "build_number": 20230213205029,
+        "version_string": "0.2.35"
       }
     },
     {
       "data": {
-        "checksum": "e934dd908b28d05598373c0b54073b8f59ab29d2152431111b0392e431d487bb",
-        "contents_checksum": "1bad35b314cb58bde65ec5c13db3d7a7d96643783257894305cc1dbebd001e6e",
-        "size": 41007646,
-        "source": "components/google-cloud-sdk-anthoscli-linux-x86_64-20221017194419.tar.gz",
+        "checksum": "216c2fb3c1dbf150ff9262750f27abfed1059227fe88c29e0add7ee6f7a43f28",
+        "contents_checksum": "fff2393c122315fdc1987176634b1a13f1f1d88aae4c015b1329f66835f6da0a",
+        "size": 71957154,
+        "source": "components/google-cloud-sdk-anthoscli-linux-x86_64-20230213205029.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -455,16 +455,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221017194419,
-        "version_string": "0.2.30"
+        "build_number": 20230213205029,
+        "version_string": "0.2.35"
       }
     },
     {
       "data": {
-        "checksum": "967a906d85604a57d95f2160e61aaaee8c59016d3bc81a32ad8efd2e7e66bb17",
-        "contents_checksum": "3f1a1c3f08ffa6fe114b591048b8ccce73abe07f44199938407179cbac7ea5e8",
-        "size": 40165729,
-        "source": "components/google-cloud-sdk-anthoscli-windows-x86-20221017194419.tar.gz",
+        "checksum": "ef1db6a1b54163977812e552abf21083479a163098e786d4a16deda66bed3ee6",
+        "contents_checksum": "6fc3664b6bb933c3fa356bc20d60047c776a1299f2c7962ce998e45e7d208e8e",
+        "size": 69205254,
+        "source": "components/google-cloud-sdk-anthoscli-windows-x86-20230213205029.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -488,16 +488,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221017194419,
-        "version_string": "0.2.30"
+        "build_number": 20230213205029,
+        "version_string": "0.2.35"
       }
     },
     {
       "data": {
-        "checksum": "7e8bec53af13abf4c0de8f660cd752fc3a192b3057ad63d76fffc7403b05bc2f",
-        "contents_checksum": "b1e272ce8783ebb50f61cbbbd002e306caaa30692e14a1ca7b9bc5d58548a305",
-        "size": 41164819,
-        "source": "components/google-cloud-sdk-anthoscli-windows-x86_64-20221017194419.tar.gz",
+        "checksum": "d79d6455f5bad1165ea4d3af4621b7c6d9115d982c590c73791f9a8c9a33ced8",
+        "contents_checksum": "a41704bd9be2c0131a24957b8358490601ed5ff123ce373442a5bf0a6a10c93e",
+        "size": 72060854,
+        "source": "components/google-cloud-sdk-anthoscli-windows-x86_64-20230213205029.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -521,8 +521,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221017194419,
-        "version_string": "0.2.30"
+        "build_number": 20230213205029,
+        "version_string": "0.2.35"
       }
     },
     {
@@ -560,15 +560,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.9.72"
+        "version_string": "1.9.73"
       }
     },
     {
       "data": {
-        "checksum": "7eb024d38ca4287ae4b801f0406ddf96ec9a038a24b44ff47e08598043fffcb5",
-        "contents_checksum": "edf102f8324654513dbbda4c2ef08e4c326da5e07fded3812cdda40dcc6a3779",
-        "size": 4164730,
-        "source": "components/google-cloud-sdk-app-engine-go-darwin-arm-20220107150005.tar.gz",
+        "checksum": "9ee98c4e0d8b8ab0b611f009dabb7ff970ab3aae3d9b3670137f06e22c24f23d",
+        "contents_checksum": "9ce47001c34dd733d7b9af5cef0c9143c5e332cd53c42581fd3413bcfb986687",
+        "size": 4456298,
+        "source": "components/google-cloud-sdk-app-engine-go-darwin-arm-20230317195124.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -594,16 +594,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220107150005,
-        "version_string": "1.9.72"
+        "build_number": 20230317195124,
+        "version_string": "1.9.73"
       }
     },
     {
       "data": {
-        "checksum": "a6bd5fe9b82e6e48592bffe7c319c042644d2935f422653d6ca6962d1607593f",
-        "contents_checksum": "7e3ea0397ca5204f324f96bd98f4cb3c66081dc692336ab834aa51f052f3b88f",
-        "size": 4320254,
-        "source": "components/google-cloud-sdk-app-engine-go-darwin-x86_64-20211210155428.tar.gz",
+        "checksum": "eab5919985bc653e824aacf3f7cb512c5c6dc704c7126c5324f918321f51fb6e",
+        "contents_checksum": "3bf2f6a279d32628645bc05f6aa442557b502c12b639541aa72c11b597b6f9e4",
+        "size": 4654616,
+        "source": "components/google-cloud-sdk-app-engine-go-darwin-x86_64-20230317195124.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -629,16 +629,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20211210155428,
-        "version_string": "1.9.72"
+        "build_number": 20230317195124,
+        "version_string": "1.9.73"
       }
     },
     {
       "data": {
-        "checksum": "b1db6b942bc01f490a6299a9f115f4e11249125d5d50145385bbb6cfb8df3854",
-        "contents_checksum": "cad0737a0c9c29e686b230c13324c74dd64c28add244ba8cd3cba7b2027c0444",
-        "size": 4124968,
-        "source": "components/google-cloud-sdk-app-engine-go-linux-arm-20220107150005.tar.gz",
+        "checksum": "02ce33c22af742bc894e89c58b6da16eb2a5e9bb27b47ed7c7efc4e5d601027e",
+        "contents_checksum": "c34d60f0ad1db0ffaab6d7f185ace22f9b684ce0c45364027b711aa2f5e1ec2e",
+        "size": 4409259,
+        "source": "components/google-cloud-sdk-app-engine-go-linux-arm-20230317195124.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -664,16 +664,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220107150005,
-        "version_string": "1.9.72"
+        "build_number": 20230317195124,
+        "version_string": "1.9.73"
       }
     },
     {
       "data": {
-        "checksum": "700fc1f67d85f439e70ea74f5900d0810fd43225416f54c6712e5b5b5c6fa63c",
-        "contents_checksum": "05f6c1ca0bed61e98dd6ed38824c3fa3205e519801e39778f36ca4c043e2a866",
-        "size": 4419403,
-        "source": "components/google-cloud-sdk-app-engine-go-linux-x86-20211210155428.tar.gz",
+        "checksum": "69b03dbfe6a5a15f5923602fe3b0b47f20b7be0e2bd460d40bbf061f663985b4",
+        "contents_checksum": "ccb2ea5318acbaaba5fc1fb8ab0884be0af7eb85b1029f837db2423adac7603a",
+        "size": 4808474,
+        "source": "components/google-cloud-sdk-app-engine-go-linux-x86-20230317195124.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -699,16 +699,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20211210155428,
-        "version_string": "1.9.72"
+        "build_number": 20230317195124,
+        "version_string": "1.9.73"
       }
     },
     {
       "data": {
-        "checksum": "61d3e66633a172238431d30209e646667b5608b623ea0d31a2397704b09f47a0",
-        "contents_checksum": "9bd4b565d108db2fbe7cc8150cba9e8774380c898409c6bfd3a96b51513dc47d",
-        "size": 4407886,
-        "source": "components/google-cloud-sdk-app-engine-go-linux-x86_64-20211210155428.tar.gz",
+        "checksum": "a87fbb39717e40303347c0c67e0984f918a5623895c25eddb8fc1a9458482cd5",
+        "contents_checksum": "4460f4ae203876f88313526f9916132f9d8aa25297cdf90939b01361e3c89a71",
+        "size": 4720972,
+        "source": "components/google-cloud-sdk-app-engine-go-linux-x86_64-20230317195124.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -734,16 +734,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20211210155428,
-        "version_string": "1.9.72"
+        "build_number": 20230317195124,
+        "version_string": "1.9.73"
       }
     },
     {
       "data": {
-        "checksum": "0a36462f03981be984ed591f7655fe0a01763b42d8cea40aaec727f2a3627f90",
-        "contents_checksum": "28164bba9a55357f09f2682e6e628e1b3860a434ceefdd697d7bb3fc04f864cf",
-        "size": 4412927,
-        "source": "components/google-cloud-sdk-app-engine-go-windows-x86-20211210155428.tar.gz",
+        "checksum": "1d8f7cf92fc9420902fc2ab6db77b1b02ffd396b6afef62c229494066299dd09",
+        "contents_checksum": "d37b785758e21ffdf03a30ef3eebc8cf1d1a77918c04a8be2295a9c77608142a",
+        "size": 4916192,
+        "source": "components/google-cloud-sdk-app-engine-go-windows-x86-20230317195124.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -769,16 +769,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20211210155428,
-        "version_string": "1.9.72"
+        "build_number": 20230317195124,
+        "version_string": "1.9.73"
       }
     },
     {
       "data": {
-        "checksum": "e96f10ecd585eb69d9a8a296e8963cb22a1613d63a94b88e54d9108d088a868b",
-        "contents_checksum": "e504a1ab5135fcfb597f22739fe3595337887603d1908b77c755616b9d923310",
-        "size": 4365713,
-        "source": "components/google-cloud-sdk-app-engine-go-windows-x86_64-20211210155428.tar.gz",
+        "checksum": "79242a945bf952a935039590440dbb6cef9323285378255ae25d0719e18590b6",
+        "contents_checksum": "546d214135b59654bdac7837244ed0b054257202f64561d0aa66707df13f25d5",
+        "size": 4784421,
+        "source": "components/google-cloud-sdk-app-engine-go-windows-x86_64-20230317195124.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -804,8 +804,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20211210155428,
-        "version_string": "1.9.72"
+        "build_number": 20230317195124,
+        "version_string": "1.9.73"
       }
     },
     {
@@ -1020,10 +1020,10 @@
     },
     {
       "data": {
-        "checksum": "935ed84f8d7ca546bbf21fc6a85fdcf0dfabdc7c3f886a3c157eb8b02171c265",
-        "contents_checksum": "12fad2a7773798f1eef38edfb2507eff6fd25f08eec8245910ac559229dad295",
-        "size": 67584086,
-        "source": "components/google-cloud-sdk-app-engine-java-20220930201803.tar.gz",
+        "checksum": "b53004d4d4439fa8e404409acfbb10893cb3546a0e369b914bac3e81e7e0f644",
+        "contents_checksum": "bb23237e8ce620be4b8102c87b1f1f8473a0fe1e5b1409be50678051e7e67951",
+        "size": 67693771,
+        "source": "components/google-cloud-sdk-app-engine-java-20230317195124.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1041,8 +1041,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20220930201803,
-        "version_string": "2.0.9"
+        "build_number": 20230317195124,
+        "version_string": "2.0.12"
       }
     },
     {
@@ -1142,10 +1142,10 @@
     },
     {
       "data": {
-        "checksum": "c6b1aeadabd28412ae830a18a06d23dbb3478cab8a3910d7b6eee6d6510e8d9c",
-        "contents_checksum": "405f37fbacbc8e2d9f5b0c88378b927cd62fcd6a6eb6d165478eb73821aea935",
-        "size": 9044876,
-        "source": "components/google-cloud-sdk-app-engine-python-20220826172526.tar.gz",
+        "checksum": "323a335ae7cc5bfc5d26bf192a1fab11d23f912b369fe8b16c3240bb0ef0f2f7",
+        "contents_checksum": "0223717c76b651d517cdedd4db71d66f66abeeffa486b6944ce976c97bce4bcc",
+        "size": 8827754,
+        "source": "components/google-cloud-sdk-app-engine-python-20230310163703.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1164,8 +1164,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20220826172526,
-        "version_string": "1.9.101"
+        "build_number": 20230310163703,
+        "version_string": "1.9.103"
       }
     },
     {
@@ -1432,7 +1432,7 @@
         "checksum": "707d412854a14450b4fddee199d258e75946fe51b44eb2980c8cd7e274c15760",
         "contents_checksum": "0b4e9d8e6394dc841aece07ca4da91920a460cbd7ec22495be4a2b4f46635b4d",
         "size": 797,
-        "source": "components/google-cloud-sdk-beta-20221101212107.tar.gz",
+        "source": "components/google-cloud-sdk-beta-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1449,8 +1449,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20221101212107,
-        "version_string": "2022.11.01"
+        "build_number": 20230324213959,
+        "version_string": "2023.03.24"
       }
     },
     {
@@ -1765,10 +1765,10 @@
     },
     {
       "data": {
-        "checksum": "030f7c6c279c7acd501d5cff741e6e9e9d70a14c53aee8437b0bf4d78a8c5e62",
-        "contents_checksum": "7b114b8a3afadd87633141a27273896255b31115dcf1c9d5cdb129c327d4477b",
-        "size": 1690545,
-        "source": "components/google-cloud-sdk-bq-20221101212107.tar.gz",
+        "checksum": "3b47dbf200e0e1bca926b81c1afd298e934a01fdbd32aea7693cf73561863dab",
+        "contents_checksum": "d48d61610fb430f82fea456da8c96d1729e8c5923a6a497f8ac98f50b07cf12d",
+        "size": 1661040,
+        "source": "components/google-cloud-sdk-bq-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1787,8 +1787,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20221101212107,
-        "version_string": "2.0.81"
+        "build_number": 20230324213959,
+        "version_string": "2.0.89"
       }
     },
     {
@@ -1827,10 +1827,10 @@
     },
     {
       "data": {
-        "checksum": "5ae0ba4bdf9b217a5f51f8787ba5cf2ee80ded38d7aa3a49d7040cb7302858de",
-        "contents_checksum": "68c4a31b0e8314777157a20aafb03af681d38b1ff7c95fd9b709a0e378203495",
-        "size": 2567,
-        "source": "components/google-cloud-sdk-bq-win-20210430141114.tar.gz",
+        "checksum": "d4d4e87deaf12a2c8eefe6ae5d75d9fe160149488077579dc41d6010988ad432",
+        "contents_checksum": "515edb1628a75d42d3b465d7e8c8ad5d298538e75f78d00a0cda738ac9fcce5e",
+        "size": 2660,
+        "source": "components/google-cloud-sdk-bq-win-20230106151201.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1852,8 +1852,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20210430141114,
-        "version_string": "2.0.67"
+        "build_number": 20230106151201,
+        "version_string": "2.0.84"
       }
     },
     {
@@ -1991,7 +1991,7 @@
         "core"
       ],
       "details": {
-        "description": "Provides stand-alone Python 3.9.12 installation for UNIX.",
+        "description": "Provides stand-alone Python 3.9.16 installation for UNIX.",
         "display_name": "Bundled Python 3.9"
       },
       "id": "bundled-python3-unix",
@@ -2009,15 +2009,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "3.9.12"
+        "version_string": "3.9.16"
       }
     },
     {
       "data": {
-        "checksum": "34e4c2a1c15f45e6142b059f9e13813aa5a49c5a0a32ae4aa2b787fb1144f1fe",
-        "contents_checksum": "2aa3b48f270bdc5b8e2bbf512b7ff80b36f2bbadd57c61628b19b623d71ebed4",
-        "size": 65223088,
-        "source": "components/google-cloud-sdk-bundled-python3-unix-linux-x86_64-20220506143240.tar.gz",
+        "checksum": "0d85b7ba8c3b49c50d5e9296f6468afec497b4103f411e09f73798ca148b339d",
+        "contents_checksum": "a9d92675ac83d7b79d43de2e06e9efe0ffac2afee080872f684706ecddba8e31",
+        "size": 66467643,
+        "source": "components/google-cloud-sdk-bundled-python3-unix-linux-x86_64-20230303155151.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2025,7 +2025,7 @@
         "core"
       ],
       "details": {
-        "description": "Provides stand-alone Python 3.9.12 installation for UNIX.",
+        "description": "Provides stand-alone Python 3.9.16 installation for UNIX.",
         "display_name": "Bundled Python 3.9"
       },
       "id": "bundled-python3-unix-linux-x86_64",
@@ -2042,16 +2042,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220506143240,
-        "version_string": "3.9.12"
+        "build_number": 20230303155151,
+        "version_string": "3.9.16"
       }
     },
     {
       "data": {
-        "checksum": "67eea3b181e7de3ac9133214bc03c0784aa746a55172a3935e07c26d0b27a3cf",
-        "contents_checksum": "054233368a0de21a5bdc38275418db4ed263191adc85f5e1196795169ef56c0d",
-        "size": 20496613,
-        "source": "components/google-cloud-sdk-bundled-python3-windows-x86-20220506143240.tar.gz",
+        "checksum": "33fbead315d17079a81e571d00477f289a62ab21b92e43808ce5cba0db73b1a6",
+        "contents_checksum": "3e21c855a128106326db955f67c88b46f341fe732674c17e981a08d2b2ba5379",
+        "size": 20656105,
+        "source": "components/google-cloud-sdk-bundled-python3-windows-x86-20230130152419.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2076,16 +2076,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220506143240,
+        "build_number": 20230130152419,
         "version_string": "3.9.12"
       }
     },
     {
       "data": {
-        "checksum": "ba15e08bfb91ea0bbefbee8e1cd74fec52ecc10ae318f592dc9c78fd7658d9d7",
-        "contents_checksum": "dea9551901841c338e21f4891f6aa5c969f868fb2bb6db3670b31a9efe608aa9",
-        "size": 22319841,
-        "source": "components/google-cloud-sdk-bundled-python3-windows-x86_64-20220506143240.tar.gz",
+        "checksum": "de9d580c1b2e61656a41f70d84ceed4f3aeaf852de914bd2c7f4774bdc0e1912",
+        "contents_checksum": "1b86b99bf3081de1aabd7f09364de608dce3d9221142e5bc0adbb8a31f3652f5",
+        "size": 22352936,
+        "source": "components/google-cloud-sdk-bundled-python3-windows-x86_64-20230130152419.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2110,7 +2110,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220506143240,
+        "build_number": 20230130152419,
         "version_string": "3.9.12"
       }
     },
@@ -2148,15 +2148,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.12.1"
+        "version_string": "0.13.0"
       }
     },
     {
       "data": {
-        "checksum": "ce4a9b03969df383d665af66262a8c8bc7705b63863b829594ef83b9698ddf90",
-        "contents_checksum": "9eae75345999163145e2883a699e5f6fbe46ebf871f8973a5bbf3349aba86607",
-        "size": 10153706,
-        "source": "components/google-cloud-sdk-cbt-darwin-arm-20221014224505.tar.gz",
+        "checksum": "1e122e1f8ce63f99616e8c36345e4f4a232a289628445ec9793e0497f947dd05",
+        "contents_checksum": "e4ee910acd3ee7ffecebdb1c2c291beaa446b2af0ad3af562360d05c53b46fa4",
+        "size": 10302644,
+        "source": "components/google-cloud-sdk-cbt-darwin-arm-20221205224721.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2180,8 +2180,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221014224505,
-        "version_string": "0.12.1"
+        "build_number": 20221205224721,
+        "version_string": "0.13.0"
       }
     },
     {
@@ -2219,10 +2219,10 @@
     },
     {
       "data": {
-        "checksum": "799bd8513a14e5055b4ea0fb923942f7c5f4a56eda1c06568dcbaeb8f1cdc416",
-        "contents_checksum": "d9c840877d5d0a7d1da6caa5f7c23c3a2590ffc83a91a8f7fa3ae69789018fa3",
-        "size": 10479929,
-        "source": "components/google-cloud-sdk-cbt-darwin-x86_64-20221014224505.tar.gz",
+        "checksum": "10b41dce042e6afd4519484387dbd490b15ce5ee9c2bc25461dc9aaa079a37f1",
+        "contents_checksum": "da3c1a6bc4b3896527cca0e614af13e0c16633d63efef2c76a36d71efde21278",
+        "size": 10655029,
+        "source": "components/google-cloud-sdk-cbt-darwin-x86_64-20221205224721.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2246,16 +2246,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221014224505,
-        "version_string": "0.12.1"
+        "build_number": 20221205224721,
+        "version_string": "0.13.0"
       }
     },
     {
       "data": {
-        "checksum": "6ec4f34ed087dddb583ca4bac80d5cc6b6e3ff094ce9ed44591028b0add30b62",
-        "contents_checksum": "be738ecb2d456e0599b23266743c60b0fa5d997763599c53ff2a639751f13025",
-        "size": 10017317,
-        "source": "components/google-cloud-sdk-cbt-linux-arm-20221014224505.tar.gz",
+        "checksum": "1f5798e8d0debb9a70ce5c2c2b55351ba3f463e77ee6e2bff36bd3711d4fe3f3",
+        "contents_checksum": "36e2269c38a54a343e82ccf8322a86f59d63ef68abad8293083576a3469f789b",
+        "size": 10171654,
+        "source": "components/google-cloud-sdk-cbt-linux-arm-20221205224721.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2279,16 +2279,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221014224505,
-        "version_string": "0.12.1"
+        "build_number": 20221205224721,
+        "version_string": "0.13.0"
       }
     },
     {
       "data": {
-        "checksum": "84c54cdd1ebcffc9b8e3b3766aaa544b4dd1b7f25487b45943f2547bd2ab18c4",
-        "contents_checksum": "7e4841071a19c58fa5fdd81c98e795c7ed7b9ca2a1cc70304f10ab1ed45c95d7",
-        "size": 10535758,
-        "source": "components/google-cloud-sdk-cbt-linux-x86-20221014224505.tar.gz",
+        "checksum": "000120b6f789408e13750784352b6d933729680c38b6695f15843e72cb92db17",
+        "contents_checksum": "9eece280f36b3b5a05f0013258c7cda7ab0b15dd238b1afcbdee0dcf846d26a8",
+        "size": 10736065,
+        "source": "components/google-cloud-sdk-cbt-linux-x86-20221205224721.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2312,16 +2312,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221014224505,
-        "version_string": "0.12.1"
+        "build_number": 20221205224721,
+        "version_string": "0.13.0"
       }
     },
     {
       "data": {
-        "checksum": "ca3cd618da4d584001454cb9cb45a293eb3a6e8459acc0e6027902c00a794326",
-        "contents_checksum": "10f90b193233e927ced9c68ab9233e67dff64a086a68dadbeb6b56f3a1c206b1",
-        "size": 10709359,
-        "source": "components/google-cloud-sdk-cbt-linux-x86_64-20221014224505.tar.gz",
+        "checksum": "7dee5e08893083f3a87e7df67c4eb708152de50f2d0423d4d839f9bccb859d28",
+        "contents_checksum": "40bc7f273eb7d6181ea550499f9343a06130e404abbf18ba9e71fa58b858b6ff",
+        "size": 10891694,
+        "source": "components/google-cloud-sdk-cbt-linux-x86_64-20221205224721.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2345,16 +2345,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221014224505,
-        "version_string": "0.12.1"
+        "build_number": 20221205224721,
+        "version_string": "0.13.0"
       }
     },
     {
       "data": {
-        "checksum": "e5ed503194851a5f2392d45395805707ab094e5b1fbf2c2e133fc5da9f5b4aa3",
-        "contents_checksum": "2f435c94f0cf79313944d3819a286e3a531e8de8295c2d916210b6520eff3243",
-        "size": 10627303,
-        "source": "components/google-cloud-sdk-cbt-windows-x86-20221014224505.tar.gz",
+        "checksum": "5a577a161e08fad125c262f7529b9b6954522f7eff89297ee4e5537450cb9b7f",
+        "contents_checksum": "7819039981a2f0813e685d7cebac090a274b613497060e5886a8f4b8b17ac514",
+        "size": 10825693,
+        "source": "components/google-cloud-sdk-cbt-windows-x86-20221205224721.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2378,16 +2378,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221014224505,
-        "version_string": "0.12.1"
+        "build_number": 20221205224721,
+        "version_string": "0.13.0"
       }
     },
     {
       "data": {
-        "checksum": "2e5495bf0049f17e57f77fc2aeff0889bffddd70fbd35055b822a000d58c1233",
-        "contents_checksum": "c2e1584f4d7074e5b4a9b5638217d7c44e8d24c7cc5ccd9f9d93f075db6de8f1",
-        "size": 10685991,
-        "source": "components/google-cloud-sdk-cbt-windows-x86_64-20221014224505.tar.gz",
+        "checksum": "aea7bad39416a751cff8a421e4519ea07092ddaf1705777f09f172bd51036c93",
+        "contents_checksum": "230697b231d07b6fe5ddc7824640769acc6536278e849b8c681ea543392d4e31",
+        "size": 10856641,
+        "source": "components/google-cloud-sdk-cbt-windows-x86_64-20221205224721.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2411,8 +2411,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221014224505,
-        "version_string": "0.12.1"
+        "build_number": 20221205224721,
+        "version_string": "0.13.0"
       }
     },
     {
@@ -2572,10 +2572,10 @@
     },
     {
       "data": {
-        "checksum": "ca78b8ebadd0bf5ce42bde5975bbd0f8f79df4dd926ba6ab6bd68b2e12367ec2",
-        "contents_checksum": "2f8fe1680cea2e545ae13628c7d26af6e22d249b892da0243b10461b928884ce",
-        "size": 42140696,
-        "source": "components/google-cloud-sdk-cloud-firestore-emulator-20220708145531.tar.gz",
+        "checksum": "a52eb1dda3325d75d78cbb79c6e8af98b5c01253cb7308b263710d63e8ab3b72",
+        "contents_checksum": "4460720582fb6618d23a181fbbe5644d7eabcf18b74275338923e3bac7181545",
+        "size": 43642102,
+        "source": "components/google-cloud-sdk-cloud-firestore-emulator-20230317195124.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2592,8 +2592,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20220708145531,
-        "version_string": "1.14.4"
+        "build_number": 20230317195124,
+        "version_string": "1.16.1"
       }
     },
     {
@@ -2818,15 +2818,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.4.6"
+        "version_string": "1.4.9"
       }
     },
     {
       "data": {
-        "checksum": "d8d510eb38ca16cb9355ffbfefd1a4ba82ecaeba1d19cdc879bde80b4c9b72fa",
-        "contents_checksum": "bd28112af13c452531d558952ed9d112e565625aceb060a93ef51f460338efaf",
-        "size": 30014629,
-        "source": "components/google-cloud-sdk-cloud-spanner-emulator-linux-x86_64-20220930201803.tar.gz",
+        "checksum": "ea602c838b974d60bfaf51b16130f4c5a59463cc76a1c62f2df2eb374e3fbc4d",
+        "contents_checksum": "e3e477fda5304af371044feb9e49badd4f140e00868de5fb447af7cb07e351d8",
+        "size": 30082563,
+        "source": "components/google-cloud-sdk-cloud-spanner-emulator-linux-x86_64-20230120151534.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -2851,8 +2851,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220930201803,
-        "version_string": "1.4.6"
+        "build_number": 20230120151534,
+        "version_string": "1.4.9"
       }
     },
     {
@@ -3322,10 +3322,10 @@
     },
     {
       "data": {
-        "checksum": "490f7074f4248ece9f7fa3ffe38d841b5a681700ecf6bb9abe547b52d330806a",
-        "contents_checksum": "f4d15f6b5a3a1188fd2221820fcaf1b1965e9026147d0d41acf8e24a3a8065f8",
-        "size": 26335483,
-        "source": "components/google-cloud-sdk-core-20221101212107.tar.gz",
+        "checksum": "4a4a8f391b47659020d4721ccabe62bdb9084f25e6273dcd8f9828ba50b7384d",
+        "contents_checksum": "b59d6252aed8d184e07cfc238a39807f364bb2125941127c417234200368a143",
+        "size": 21033675,
+        "source": "components/google-cloud-sdk-core-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3346,8 +3346,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20221101212107,
-        "version_string": "2022.11.01"
+        "build_number": 20230324213959,
+        "version_string": "2023.03.24"
       }
     },
     {
@@ -3388,10 +3388,10 @@
     },
     {
       "data": {
-        "checksum": "03fca068cee37d376a81d01475541c099c9e1d11c52a4c9c39f962e20f6edce5",
-        "contents_checksum": "ccd1995010434f506a75d8140fa9b54e8009de81fcbc93b6b35d083db40dc01f",
-        "size": 3087,
-        "source": "components/google-cloud-sdk-core-win-20210430141114.tar.gz",
+        "checksum": "dad57f6cae8735bb195e3fa6b5163e7ff6a23a0da9d15f134ad1da5bce577956",
+        "contents_checksum": "4cf8b253ef5723f93895cd9241a7e4e6c31f9973f387f512c7ff94f9435d9be6",
+        "size": 3199,
+        "source": "components/google-cloud-sdk-core-win-20230106151201.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3415,110 +3415,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20210430141114,
-        "version_string": "2021.04.30"
-      }
-    },
-    {
-      "data": {
-        "checksum": "14a35a0d77ace272dc527d47da52e8179d108896e0c4ae26fc53ad7823d0ce80",
-        "contents_checksum": "e20f84db8e9b863aa4eac38e273c21c79f4e1ab6afb93743b667caf79c66fedb",
-        "size": 74849,
-        "source": "components/google-cloud-sdk-datalab-20190614191715.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "alpha",
-        "beta",
-        "core",
-        "datalab-nix",
-        "datalab-win",
-        "gcloud"
-      ],
-      "details": {
-        "description": "Provides the datalab tool for managing Google Cloud Datalab instances.",
-        "display_name": "Cloud Datalab Command Line Tool"
-      },
-      "id": "datalab",
-      "is_configuration": false,
-      "is_hidden": false,
-      "is_required": false,
-      "platform": {},
-      "platform_required": false,
-      "version": {
-        "build_number": 20190614191715,
-        "version_string": "20190610"
-      }
-    },
-    {
-      "data": {
-        "checksum": "6afdc65013c2389a52d6b8b6c7ea043b19822f31a6d3bf696e128a9bd3f8fd61",
-        "contents_checksum": "3fb8b295ae8fecb0ea685d8f6acd1cd9517f26b037a343767b21fd48ec84edc1",
-        "size": 1854,
-        "source": "components/google-cloud-sdk-datalab-nix-20220920185015.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "alpha",
-        "beta",
-        "core",
-        "datalab",
-        "gcloud"
-      ],
-      "details": {
-        "description": "Provides the datalab tool for managing Google Cloud Datalab instances.",
-        "display_name": "Cloud Datalab Command Line Tool (Platform Specific)"
-      },
-      "id": "datalab-nix",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "operating_systems": [
-          "CYGWIN",
-          "LINUX",
-          "MACOSX",
-          "MSYS"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20220920185015,
-        "version_string": "20190610"
-      }
-    },
-    {
-      "data": {
-        "checksum": "7f5703ef6932516dc1ad1324ae6f46ead4397fe265a3cb944f25ee3dfa3ecc45",
-        "contents_checksum": "ec6a4a4955c462149dd72c50090455ea579dc6c7e3b465b7f6449700cde8ddb4",
-        "size": 1433,
-        "source": "components/google-cloud-sdk-datalab-win-20210430141114.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "alpha",
-        "beta",
-        "core",
-        "datalab",
-        "gcloud"
-      ],
-      "details": {
-        "description": "Provides the datalab tool for managing Google Cloud Datalab instances.",
-        "display_name": "Cloud Datalab Command Line Tool (Platform Specific)"
-      },
-      "id": "datalab-win",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {
-        "operating_systems": [
-          "WINDOWS"
-        ]
-      },
-      "platform_required": false,
-      "version": {
-        "build_number": 20210430141114,
-        "version_string": "20190610"
+        "build_number": 20230106151201,
+        "version_string": "2023.01.06"
       }
     },
     {
@@ -3788,6 +3686,170 @@
         "version_string": "1.5.0"
       }
     },
+    {
+      "dependencies": [
+        "enterprise-certificate-proxy-darwin-arm",
+        "enterprise-certificate-proxy-darwin-x86_64",
+        "enterprise-certificate-proxy-linux-x86_64",
+        "enterprise-certificate-proxy-windows-x86_64"
+      ],
+      "details": {
+        "description": "The enterprise-certificate-proxy component is used for certificate based access to Google Cloud resources. See https://github.com/googleapis/enterprise-certificate-proxy for more information.",
+        "display_name": "enterprise-certificate-proxy"
+      },
+      "id": "enterprise-certificate-proxy",
+      "is_configuration": false,
+      "is_hidden": false,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "arm",
+          "x86_64"
+        ],
+        "operating_systems": [
+          "LINUX",
+          "MACOSX",
+          "WINDOWS"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 0,
+        "version_string": "0.2.1"
+      }
+    },
+    {
+      "data": {
+        "checksum": "01c037710f20fe53e05715439a5de469469f10ee3953076c61387de8afc38d1d",
+        "contents_checksum": "367a10efe8b2bb1ca828cc4e91472f81dcbe3e51d98b16843ebe29e250201fab",
+        "size": 6390940,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-darwin-arm-20230224152814.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "enterprise-certificate-proxy"
+      ],
+      "details": {
+        "description": "The enterprise-certificate-proxy component is used for certificate based access to Google Cloud resources. See https://github.com/googleapis/enterprise-certificate-proxy for more information.",
+        "display_name": "enterprise-certificate-proxy"
+      },
+      "id": "enterprise-certificate-proxy-darwin-arm",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "arm"
+        ],
+        "operating_systems": [
+          "MACOSX"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20230224152814,
+        "version_string": "0.2.1"
+      }
+    },
+    {
+      "data": {
+        "checksum": "d0c4da5a4668b94ad0609f414beb05fad1e6ca153b28baa846155b9d6e353a64",
+        "contents_checksum": "9f784ec794093b9aa6867dd9895ca93f7b01eef4bc5a1893303e39e2d2141a31",
+        "size": 7001595,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-darwin-x86_64-20230224152814.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "enterprise-certificate-proxy"
+      ],
+      "details": {
+        "description": "The enterprise-certificate-proxy component is used for certificate based access to Google Cloud resources. See https://github.com/googleapis/enterprise-certificate-proxy for more information.",
+        "display_name": "enterprise-certificate-proxy"
+      },
+      "id": "enterprise-certificate-proxy-darwin-x86_64",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "x86_64"
+        ],
+        "operating_systems": [
+          "MACOSX"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20230224152814,
+        "version_string": "0.2.1"
+      }
+    },
+    {
+      "data": {
+        "checksum": "1a0888815cc1d5f0ecec3357ada239e5517a16b9597b7c8cfd53923f9586ca66",
+        "contents_checksum": "42eca89bab41bfe0c62e154165cd0a7fabcfa288ec5dbeaf29eb1962625026db",
+        "size": 6954244,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-linux-x86_64-20230224152814.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "enterprise-certificate-proxy"
+      ],
+      "details": {
+        "description": "The enterprise-certificate-proxy component is used for certificate based access to Google Cloud resources. See https://github.com/googleapis/enterprise-certificate-proxy for more information.",
+        "display_name": "enterprise-certificate-proxy"
+      },
+      "id": "enterprise-certificate-proxy-linux-x86_64",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "x86_64"
+        ],
+        "operating_systems": [
+          "LINUX"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20230224152814,
+        "version_string": "0.2.1"
+      }
+    },
+    {
+      "data": {
+        "checksum": "913e96308ecbb2ec3b57d0b1fe1e78b300667b6972e462d95c06bfd78d0abd6a",
+        "contents_checksum": "c297205a2740033a3ba718d8d00af9dc027f73025f51ce777be157daeec2e6e2",
+        "size": 7325184,
+        "source": "components/google-cloud-sdk-enterprise-certificate-proxy-windows-x86_64-20230224152814.tar.gz",
+        "type": "tar"
+      },
+      "dependencies": [
+        "enterprise-certificate-proxy"
+      ],
+      "details": {
+        "description": "The enterprise-certificate-proxy component is used for certificate based access to Google Cloud resources. See https://github.com/googleapis/enterprise-certificate-proxy for more information.",
+        "display_name": "enterprise-certificate-proxy"
+      },
+      "id": "enterprise-certificate-proxy-windows-x86_64",
+      "is_configuration": false,
+      "is_hidden": true,
+      "is_required": false,
+      "platform": {
+        "architectures": [
+          "x86_64"
+        ],
+        "operating_systems": [
+          "WINDOWS"
+        ]
+      },
+      "platform_required": false,
+      "version": {
+        "build_number": 20230224152814,
+        "version_string": "0.2.1"
+      }
+    },
     {
       "dependencies": [
         "core"
@@ -3845,10 +3907,10 @@
     },
     {
       "data": {
-        "checksum": "a93bc825b66488f72ffcc76e8d2345c7f56c78bddf7d12a540b9dd87d6417703",
-        "contents_checksum": "7571adfa15a0bc8612015fd522065ba3730c5863b10f8bb117951e81a3b24979",
-        "size": 1211045,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-arm-20220729144039.tar.gz",
+        "checksum": "2046c1b645a14c7119a348d0de21b5fc82db1920c19258376abbef9b5ffe9bf1",
+        "contents_checksum": "8b167288e9a026643714db5a72aabdc70a0195f58218c55c0ce0adeab2113cec",
+        "size": 1229607,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-arm-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3872,16 +3934,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220729144039,
+        "build_number": 20230324213959,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "766f6271d8ad1de1b2b803e7aca680abc445344e30dbb448ead0b98b041ad70a",
-        "contents_checksum": "b8e4eee009bbb6e2d521353569e20f32a66a9f5decd79915baee05eb64b2ac1a",
-        "size": 1250758,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-x86_64-20220729144039.tar.gz",
+        "checksum": "a51d2f997a8a616c1b79ab2525ae7fc38e42ffcf26c308243084838f01d60212",
+        "contents_checksum": "d3f0aeeabb4e9a4f48edb299ac050b3415391347ca5da5351b7e69072f2c8168",
+        "size": 1274220,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-darwin-x86_64-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3905,16 +3967,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220729144039,
+        "build_number": 20230324213959,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "43b90a729bd21d0e8063ad03c6c00d9436b09e970d4804cdf466e93d514a5ace",
-        "contents_checksum": "f61c2a2be9bde67f61846e8d574cd67ab944b6b164fe5d4851cef363b3221477",
-        "size": 1167442,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-arm-20220729144039.tar.gz",
+        "checksum": "31ed7b97a1018c46fd3603ed0e108242c12c3ee78987e885fe0a10dd9c3d1f59",
+        "contents_checksum": "366803ae8348808c4f1927d2b3a6d7b15fe11652d8919aa1750a8abb936723c1",
+        "size": 1192526,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-arm-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3938,16 +4000,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220729144039,
+        "build_number": 20230324213959,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "eceb82509b4f08e31e21029f3689d2a08b58d27f7cb65211332292c8ea35c5f1",
-        "contents_checksum": "8b2a3c3cda6062cf9b6701f6bb538f12db7fcb8a22b9d17f7de118a949ae7bc4",
-        "size": 1232763,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86-20220729144039.tar.gz",
+        "checksum": "460d86265d67d125f6962459e75f5b27dbac2a74532c498887ab1afcf9198b3e",
+        "contents_checksum": "d46e11858e2098c927346eb2e60149115abd6c51c992d18896ab7743f594221b",
+        "size": 1254904,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3971,16 +4033,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220729144039,
+        "build_number": 20230324213959,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "bee81c890b02fe9a29a76cd982dc06b24f3b8d05a85e26c0d0da64480cb06e02",
-        "contents_checksum": "1448cbc3797bc44b38c69697134c647a52ae4fbb66aed4789d29e2b06435b080",
-        "size": 1243294,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86_64-20220729144039.tar.gz",
+        "checksum": "2d145b03895967ce63d5158b8b9416c53aa1fba619db8f506fcc09669ac9a3c5",
+        "contents_checksum": "6d35e8d85ad7a1799b4135adb66b8929153902030c75182485aa429392785d3e",
+        "size": 1269358,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-linux-x86_64-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4004,16 +4066,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220729144039,
+        "build_number": 20230324213959,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "4dd1d66aa2f129cb6366dcbd9298ea2ceb1f610e70478da9598a253b5cd7ce3f",
-        "contents_checksum": "93e3ffa333c01eb6697be5ccacc8660ded75b06d37c7e1610de853b1a64a70db",
-        "size": 1302328,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86-20220729144039.tar.gz",
+        "checksum": "907a83b69836b1f1c83cfa6dc9f0553e56960dbf3ce3f418a2affd75736665bb",
+        "contents_checksum": "2c09a270c05cb385d0122f177205e9bcd68be2178e2ba8a05ce0445d9afda11b",
+        "size": 1312973,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4037,16 +4099,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220729144039,
+        "build_number": 20230324213959,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "1a4c5f17ec212e15b7c3bc4151d541c33738bb8ae51fbd287dfcc9eb1410ce95",
-        "contents_checksum": "42b91d49eecb27a445b03945dc7a51f17c70b8f0214f2b291984e15ba5f9e8d3",
-        "size": 1308403,
-        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86_64-20220729144039.tar.gz",
+        "checksum": "c92c9210563a88cb5d6ff8d80a39f9f2b67b2175471b608709c9cebcf0911d50",
+        "contents_checksum": "43ef9154777bf3976daf7279b8f9ead5a87530cb5f088b34aa7c471f6f6feeb4",
+        "size": 1324157,
+        "source": "components/google-cloud-sdk-gcloud-crc32c-windows-x86_64-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4070,16 +4132,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220729144039,
+        "build_number": 20230324213959,
         "version_string": "1.0.0"
       }
     },
     {
       "data": {
-        "checksum": "10bdb5f7113a488176c21f50dfdddb5e648009f9de0a2c52b72447928715dcbb",
-        "contents_checksum": "01f55fcd6e6c8113b1c318cbdb5ace8e6e0b87ab07378fac830804d4d8cbd544",
-        "size": 11806585,
-        "source": "components/google-cloud-sdk-gcloud-deps-20221028134157.tar.gz",
+        "checksum": "0ca9f8770b5e9f47e1087632b887804b2300c7251f9758a3d3dfce8517c3a983",
+        "contents_checksum": "7daf6ace54f867880a3559f866438575bfb4d5cc0c7f10ec2853b0a140ad9506",
+        "size": 11784358,
+        "source": "components/google-cloud-sdk-gcloud-deps-20230224152814.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4102,8 +4164,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20221028134157,
-        "version_string": "2022.10.28"
+        "build_number": 20230224152814,
+        "version_string": "2023.02.24"
       }
     },
     {
@@ -4339,10 +4401,10 @@
     },
     {
       "data": {
-        "checksum": "f05dd18047abddf8795b713155354b81c2d6889ef89535bcbb758ce555b79d7a",
-        "contents_checksum": "f0cebf46aae6c63c1f92654c40acacd1a66415b710228acfc0d52a8c41e46ae1",
-        "size": 5242544,
-        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20221028134157.tar.gz",
+        "checksum": "4c7ad4739caa2b6e82874fcb8852bce5b59ec5b7afe0626ec1eb735969f359c4",
+        "contents_checksum": "9ef5c8334b61e432e6471551f8de1dc66dcd09883d302dd559c315340ea7c958",
+        "size": 5797405,
+        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4367,7 +4429,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221028134157,
+        "build_number": 20230324213959,
         "version_string": ""
       }
     },
@@ -4404,15 +4466,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.4.0"
+        "version_string": "0.5.2"
       }
     },
     {
       "data": {
-        "checksum": "a325074b54f3b3865b195d746d7a2db124c4c79cdfdb337a70544f1acb7525cb",
-        "contents_checksum": "9938fc4b12f22016c6ecdcf3baa059c4f5c4720c45c14929b11c359c65823542",
-        "size": 7477444,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-arm-20221014224505.tar.gz",
+        "checksum": "73e525287b867731cfb7aba65181ec70f7575ee2198ac56ac64a30b1106ac159",
+        "contents_checksum": "02729057ccb36e84b8cf0c416b0510dfa7d2986fe2d78f528da2fc47d5976ece",
+        "size": 7515183,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-arm-20230317195124.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4436,16 +4498,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221014224505,
-        "version_string": "0.4.0"
+        "build_number": 20230317195124,
+        "version_string": "0.5.2"
       }
     },
     {
       "data": {
-        "checksum": "80c5e20abb2cb1802aa8ff739cc02bd5b88b7bdc4109205ce208f8683de0683c",
-        "contents_checksum": "b5fffd6399a5b58931e398474088adf3cd7a8f89787654abc801aadac121c3af",
-        "size": 7825303,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-x86_64-20221014224505.tar.gz",
+        "checksum": "955c487b369ddbd25a9164fd10d4b158f414549f0737671635778f726ecd6988",
+        "contents_checksum": "917024235e489f33d3a91ab267d438cdbb70e3269f0f094ef5f7f93c1ea308c0",
+        "size": 7861085,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-x86_64-20230317195124.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4469,16 +4531,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221014224505,
-        "version_string": "0.4.0"
+        "build_number": 20230317195124,
+        "version_string": "0.5.2"
       }
     },
     {
       "data": {
-        "checksum": "f6a6521f76cc6c550e3ba37074e1fa6633be7f79ce4228a6cf720e712f231ef2",
-        "contents_checksum": "4bd7f9493a718779e77f6e9c7fd98a1606a996a13d131a0bf6247c5527a5bbbb",
-        "size": 7425346,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-arm-20221014224505.tar.gz",
+        "checksum": "24c076c59432a3e52d104c3ee43eba1ae20b0d7d29f61b43b797b5a891cda1a3",
+        "contents_checksum": "a463379d8d33575d8d08f19e64431cbdcb9b55f7795b3857de85162e0ec26df5",
+        "size": 7456415,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-arm-20230317195124.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4502,16 +4564,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221014224505,
-        "version_string": "0.4.0"
+        "build_number": 20230317195124,
+        "version_string": "0.5.2"
       }
     },
     {
       "data": {
-        "checksum": "a588fe343ec1dcd0ecf0179ae30ce0a8e4b2c1723c0a2b3639cc402e42b93fcb",
-        "contents_checksum": "5650dbbd3a09e23bc5d4217cbc8f37691b8474932ef94b751338527eedf9028d",
-        "size": 7963983,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86-20221014224505.tar.gz",
+        "checksum": "be053073314c8503269bbc9e416cd3359103a03744824cbf800303a5a587e368",
+        "contents_checksum": "67aab53b31b6b8c68e1be3ccc53e4f9af76fa51581e3cb7bf21a2fc6224ed43f",
+        "size": 8001498,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86-20230317195124.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4535,16 +4597,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221014224505,
-        "version_string": "0.4.0"
+        "build_number": 20230317195124,
+        "version_string": "0.5.2"
       }
     },
     {
       "data": {
-        "checksum": "bfd5ff74595e4e002a6f207ebade515344b4ef21e483f7aebf83a28a0e08faf8",
-        "contents_checksum": "9b02de8e40081a5804a80df7b9b41ac6721bb588032944e5fb4a644315515238",
-        "size": 7994284,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86_64-20221014224505.tar.gz",
+        "checksum": "7f0d5b657debc681bb3be6a3a99a36d07e688a7139d61d580375f32add6875c5",
+        "contents_checksum": "55f831813980c0cde2292f4d96fa93b1835605839f422625cacdb997c240244a",
+        "size": 8032285,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86_64-20230317195124.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4568,16 +4630,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221014224505,
-        "version_string": "0.4.0"
+        "build_number": 20230317195124,
+        "version_string": "0.5.2"
       }
     },
     {
       "data": {
-        "checksum": "f2e091413971f8ecfa9136ee7d7582b74250b87132b88e7128bc149f82633b80",
-        "contents_checksum": "b55f2e2e0781fbb50ad6f647c8d04eaaae86416136328737bff5c5fc30608e9f",
-        "size": 8074742,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86-20221014224505.tar.gz",
+        "checksum": "4bb2185fc71f97d1a386ba87f295b1fef27c4dc53d4177270fc88b25ab25fcbb",
+        "contents_checksum": "0c8db13d99863127911b9dc78ef3d8ab01f1af058b44862145dbfb857caabcbf",
+        "size": 8110397,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86-20230317195124.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4601,16 +4663,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221014224505,
-        "version_string": "0.4.0"
+        "build_number": 20230317195124,
+        "version_string": "0.5.2"
       }
     },
     {
       "data": {
-        "checksum": "f63707970a0627599b81174894bda9d1249af847096a1a6b0279504beb6c3bd0",
-        "contents_checksum": "72b35dcb4524ebd5b034de8cacfb4b3ed16c2397fe9a155cf8242b3bb7777163",
-        "size": 8139939,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86_64-20221014224505.tar.gz",
+        "checksum": "8443e1bec288df7c7efe34f8b9022282e0ba7c6f52ce3e86eb063f5f7cc3f36a",
+        "contents_checksum": "4006f87a94eddc0fb4e07577bbadc6433583d938c62f0e5d34e673bfbda4bbdb",
+        "size": 8173782,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86_64-20230317195124.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4634,16 +4696,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221014224505,
-        "version_string": "0.4.0"
+        "build_number": 20230317195124,
+        "version_string": "0.5.2"
       }
     },
     {
       "data": {
-        "checksum": "35693cfd5254fc7636ab7d5fb80c3220d14e15d112b61aa4512da28b59a75e8d",
-        "contents_checksum": "b44cb570ac86c827abc2441e71f5f7e499255d84439fceeaa55e9e657ecca6f6",
-        "size": 16295859,
-        "source": "components/google-cloud-sdk-gsutil-20221028134157.tar.gz",
+        "checksum": "dfdac5b6c580cee8fd9b2877d4919585261c9f142ec841bf69709befe2f1ffb4",
+        "contents_checksum": "313cdac7b2de17dfe6b39bdb2f544812974219085a165ced0ba5eb0790dc94ad",
+        "size": 16304023,
+        "source": "components/google-cloud-sdk-gsutil-20230310163703.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4662,8 +4724,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20221028134157,
-        "version_string": "5.16"
+        "build_number": 20230310163703,
+        "version_string": "5.21"
       }
     },
     {
@@ -4702,10 +4764,10 @@
     },
     {
       "data": {
-        "checksum": "e9fa362ebfd166fcd02a4a0b2be6cb1bc8070b78bc95aa6412cef27e014800a0",
-        "contents_checksum": "268fc5137f56690b853b7d9c606cf48bcc168555d8d24f02e1bb5bcdd4678305",
-        "size": 3915,
-        "source": "components/google-cloud-sdk-gsutil-win-20220920185015.tar.gz",
+        "checksum": "e0f8b5438fc2e7a1e537b6506c73027731defc9ae86b483c15a607b703f423a6",
+        "contents_checksum": "033746a560ba3295613a584cb14afc146adac492d046c0673896bf05c3810322",
+        "size": 3945,
+        "source": "components/google-cloud-sdk-gsutil-win-20230106151201.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4727,8 +4789,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220920185015,
-        "version_string": "5.13"
+        "build_number": 20230106151201,
+        "version_string": "5.17"
       }
     },
     {
@@ -4754,15 +4816,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.0.0"
+        "version_string": "2.0.2"
       }
     },
     {
       "data": {
-        "checksum": "6f36f474679ebcdc6ed9b49b17c1ca7ce97fc64723bd9701eda697ce61b20168",
-        "contents_checksum": "f052f6441bd9dc8861b868a3225867d40414d8adf90c3958039a29cf042b0bfa",
-        "size": 17239112,
-        "source": "components/google-cloud-sdk-harbourbridge-linux-x86_64-20221017194419.tar.gz",
+        "checksum": "314cd1c85749247e679f0554bc216a6631b7ae18a02d970025d1e3b802508dd1",
+        "contents_checksum": "83745593b4e201ea34f8578a971dcedd716d7c27e30f645a5a04304449d3c994",
+        "size": 23351443,
+        "source": "components/google-cloud-sdk-harbourbridge-linux-x86_64-20230217153950.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4786,8 +4848,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221017194419,
-        "version_string": "1.0.0"
+        "build_number": 20230217153950,
+        "version_string": "2.0.2"
       }
     },
     {
@@ -4818,15 +4880,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.0.0-beta.19"
+        "version_string": "1.0.0-beta.29"
       }
     },
     {
       "data": {
-        "checksum": "b931f722e809b940dede4454258572d3ba10a0f8860e874e12a64d942d9cc1f9",
-        "contents_checksum": "1add5a336c6aeef8a57e18d3651a5e0af662c7aa936d16b2144d4c6f4c85e6ff",
-        "size": 13340067,
-        "source": "components/google-cloud-sdk-kpt-darwin-arm-20221017194419.tar.gz",
+        "checksum": "81de4b83ed33b5b20ad4168a26d30924c73036501786a5116418d3d7a32825e0",
+        "contents_checksum": "fc6c6f7570b294eb7a2f0da866b0e8356dc322dcfe0a874a703fc57f7ddb1857",
+        "size": 21742097,
+        "source": "components/google-cloud-sdk-kpt-darwin-arm-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4850,16 +4912,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221017194419,
-        "version_string": "1.0.0-beta.19"
+        "build_number": 20230324213959,
+        "version_string": "1.0.0-beta.29"
       }
     },
     {
       "data": {
-        "checksum": "b8d65b2aa6ebef2cd66110e07eaa63bdb0cdacb451496c0ce8b232cfad38874d",
-        "contents_checksum": "473c6a32e11d759f368b11ba5a7c425132639d8c215ce6d828148399f8914f05",
-        "size": 13550512,
-        "source": "components/google-cloud-sdk-kpt-darwin-x86_64-20221017194419.tar.gz",
+        "checksum": "8b95c7400cc24fa8b02f1902d9db22e48fd1d148054d89001c5dc2fd179419e5",
+        "contents_checksum": "0bdbba13d63fac31c391ed903b052ee5fa186fcb7b1472a4d862610b71e9d55c",
+        "size": 23344122,
+        "source": "components/google-cloud-sdk-kpt-darwin-x86_64-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4883,16 +4945,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221017194419,
-        "version_string": "1.0.0-beta.19"
+        "build_number": 20230324213959,
+        "version_string": "1.0.0-beta.29"
       }
     },
     {
       "data": {
-        "checksum": "f5c86b9b90a422c71da4486b54e1d689260b0a385c53b370bd8b3d30463a37cc",
-        "contents_checksum": "ebe1af7ff35e83f870f7ea88b1d6a254c654994882d6da31b3baf2e77d2b4a65",
-        "size": 11659371,
-        "source": "components/google-cloud-sdk-kpt-linux-arm-20221017194419.tar.gz",
+        "checksum": "1597bafb8ce74b5138a776a7b71b7915e4125284a40cf6086a5c7359ace13239",
+        "contents_checksum": "f9346eecc880d8a588b4e249fece1b5905aeaf2421a3875a72f6d2efd56f6258",
+        "size": 18313521,
+        "source": "components/google-cloud-sdk-kpt-linux-arm-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4916,16 +4978,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221017194419,
-        "version_string": "1.0.0-beta.19"
+        "build_number": 20230324213959,
+        "version_string": "1.0.0-beta.29"
       }
     },
     {
       "data": {
-        "checksum": "dbe3826e7ccafccb75447dc0032cb093f15413e1e9d7dcc944b4473352eaca5d",
-        "contents_checksum": "932dc7ed6443b5d62e5fc74ecd4982c6a0f3bcacbb5c4019b1c9112cef0f9e48",
-        "size": 12897764,
-        "source": "components/google-cloud-sdk-kpt-linux-x86_64-20221017194419.tar.gz",
+        "checksum": "17f8036e4dcf1c9d385f19b91a211b4b05ec7bbf0d491c89d5bdf1f1983400c3",
+        "contents_checksum": "50e6b41708884530b4ab480e037e8b7a5eddd7657de90477458395caed8bd763",
+        "size": 20378814,
+        "source": "components/google-cloud-sdk-kpt-linux-x86_64-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4949,16 +5011,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221017194419,
-        "version_string": "1.0.0-beta.19"
+        "build_number": 20230324213959,
+        "version_string": "1.0.0-beta.29"
       }
     },
     {
       "data": {
-        "checksum": "7856f8122d27e23899e913ba4fad9700ee6c2abafc9abcf487248ba2db57321c",
-        "contents_checksum": "8bc4e63305e3309718a8f77c23552d310b167cb9e636e42b69c2b44f7b3657dd",
-        "size": 48204,
-        "source": "components/google-cloud-sdk-kubectl-20221017194419.tar.gz",
+        "checksum": "1ef6835ec996cab924206a652e8f80a0fab4dea2e7f01f60311c3276ac380b61",
+        "contents_checksum": "bd7b922fd563e96052235916aea0fa37207d0526c034ea7d7861c539755e8d17",
+        "size": 35450,
+        "source": "components/google-cloud-sdk-kubectl-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4982,16 +5044,16 @@
       "platform": {},
       "platform_required": true,
       "version": {
-        "build_number": 20221017194419,
-        "version_string": "1.22.14"
+        "build_number": 20230324213959,
+        "version_string": "1.24.12"
       }
     },
     {
       "data": {
-        "checksum": "21d6b384830db24c47ad84eed130e0ac43c5092cafbfe64a5c2b1f767a2d3bdd",
-        "contents_checksum": "7030de0f4f7c209f9db17e0926b19bb665f81977082e1c75359235f00eabafe9",
-        "size": 82321843,
-        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20220923141408.tar.gz",
+        "checksum": "6615777d5da7c0e97767147e9bba143fb5d6d7506406b5a3f2195e17740f161a",
+        "contents_checksum": "ea86574e2f7f8a9f46d7b226ea5a5aa7a7a51c03e7bff6d97f79b0d06631eef2",
+        "size": 97310652,
+        "source": "components/google-cloud-sdk-kubectl-darwin-arm-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5016,16 +5078,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20220923141408,
-        "version_string": "1.22.14"
+        "build_number": 20230324213959,
+        "version_string": "1.24.12"
       }
     },
     {
       "data": {
-        "checksum": "1e3068a62f3afa8e46782e22880ae35f6358e4b637956a7cb6116cd08aa4ff71",
-        "contents_checksum": "f217554c39fdf2744df60e20e1b3da9fa384e1f8ffc2b813ee3fdbd138f6e9b4",
-        "size": 97570066,
-        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20220923141408.tar.gz",
+        "checksum": "c53c1affee814dcfb82a26e4875ba9a88413bd2a28f7f9db416e4b5469bef5ea",
+        "contents_checksum": "f8e8335772735554cb6b15cc39e1ea6064db03e3d8da56a906e4d727e50e8dc8",
+        "size": 101838395,
+        "source": "components/google-cloud-sdk-kubectl-darwin-x86_64-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5050,16 +5112,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20220923141408,
-        "version_string": "1.22.14"
+        "build_number": 20230324213959,
+        "version_string": "1.24.12"
       }
     },
     {
       "data": {
-        "checksum": "52e38b9e2ae7a948af11d9fc4bf4d355ef15fbbcd74226710ab01f7da32ac35a",
-        "contents_checksum": "831a4170256641069a14fdfae161c780b1210938b3fa7881819cea3b3bea7c4f",
-        "size": 86262197,
-        "source": "components/google-cloud-sdk-kubectl-linux-arm-20220923141408.tar.gz",
+        "checksum": "cbd836abf6a889a8fff71136de04e0a9e3a9c10cb1bb3f6a42d44e57601db04b",
+        "contents_checksum": "6f199a1549d7e90df24de3ebe60cde6ae4ec80921114a1aca91a705be123d85e",
+        "size": 90572129,
+        "source": "components/google-cloud-sdk-kubectl-linux-arm-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5084,16 +5146,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20220923141408,
-        "version_string": "1.22.14"
+        "build_number": 20230324213959,
+        "version_string": "1.24.12"
       }
     },
     {
       "data": {
-        "checksum": "71a1963cbeb19cfe29b65bfc50f1cf9c2468fe13632a4325160b81ecb01c6aa9",
-        "contents_checksum": "92480f7feaa3e8cda1a573eebfdca4109fb64df5f759dd3ae266a64b03cbdd26",
-        "size": 86774419,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86-20220923141408.tar.gz",
+        "checksum": "9403baea67e9c4baec41b1fa3c90e803978b5d18a2e212931b3d9f940d1ec81c",
+        "contents_checksum": "0f3cb1e140157eb3570863f05bcdf846a927b8bd74cd37f1794f0a4916a300b0",
+        "size": 91230399,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5118,16 +5180,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20220923141408,
-        "version_string": "1.22.14"
+        "build_number": 20230324213959,
+        "version_string": "1.24.12"
       }
     },
     {
       "data": {
-        "checksum": "ae520fa71535f79bcc12515c6f1421fca9ece08b0ed59f7ee406756ba48561dd",
-        "contents_checksum": "0b465529d9e1674a10fc52ab12fb2db1253572ca020e9e57f2bb56be7edb14ca",
-        "size": 92944406,
-        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20220923141408.tar.gz",
+        "checksum": "f646b481b855b508bf6eba6f8c765bf55706aeb24e1cf3995d0176b0eb4c9a03",
+        "contents_checksum": "080f7d74f600c04ea2210f69092fd365a5c0cd9302870e789dd7c3977ee22493",
+        "size": 97072962,
+        "source": "components/google-cloud-sdk-kubectl-linux-x86_64-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5152,8 +5214,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20220923141408,
-        "version_string": "1.22.14"
+        "build_number": 20230324213959,
+        "version_string": "1.24.12"
       }
     },
     {
@@ -5356,10 +5418,10 @@
     },
     {
       "data": {
-        "checksum": "28440941a732c6dfda5f05efc0cba74023c913f825871c90ae3c06b14ad2bdda",
-        "contents_checksum": "95a17b296f14a9d7d0dfced9ad0a55c941fccc83c99b168b3ba9853e3adba360",
-        "size": 91332851,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86-20220923141408.tar.gz",
+        "checksum": "7e8e6cd99e980ce55d77f89659888646743eddb673b974b8fc9761fc65bbdf2e",
+        "contents_checksum": "4f31395a7e38d0298f40193d237c0a805c19f9abc92e9c5835affbe76e558951",
+        "size": 95844144,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5386,16 +5448,16 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20220923141408,
-        "version_string": "1.22.14"
+        "build_number": 20230324213959,
+        "version_string": "1.24.12"
       }
     },
     {
       "data": {
-        "checksum": "b21d319af27d9765f51be9c3b44807c3ca1769beec3674568dc81409f6334186",
-        "contents_checksum": "a87f48bab704f3f53d9d7b7ea2280a60c793963387d24b0db227e8502ea2995a",
-        "size": 94323359,
-        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20220923141408.tar.gz",
+        "checksum": "28ede713dcdb6c6f19609f93bad44a558b7bd7937889ba7c7c3204c15073c738",
+        "contents_checksum": "3067f236fa529433fb01b0f37aba20c0861ef4aa0bbb5493d5e0ef677dd43401",
+        "size": 98379081,
+        "source": "components/google-cloud-sdk-kubectl-windows-x86_64-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5422,8 +5484,8 @@
       },
       "platform_required": true,
       "version": {
-        "build_number": 20220923141408,
-        "version_string": "1.22.14"
+        "build_number": 20230324213959,
+        "version_string": "1.24.12"
       }
     },
     {
@@ -5617,15 +5679,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.5.5"
+        "version_string": "1.5.7"
       }
     },
     {
       "data": {
-        "checksum": "2230f6a617b2c51e9f7564a4e7c2e63e43cee3d84cfb5284eb8754b8b7f3c018",
-        "contents_checksum": "ad6785c1d95cbdb9130338c96b07442e1f49a2a4c0d7cf29c72dd445070308bc",
-        "size": 12035272,
-        "source": "components/google-cloud-sdk-local-extract-darwin-arm-20221017194419.tar.gz",
+        "checksum": "feb55ccc59e22cf790514b673977165f1d8549d9b6bd0e8ad9fcd3c5933ada5e",
+        "contents_checksum": "6793b48653e62dc39b34e61761e06a4b67d896105a0e72e3ce6f466bde0ebf27",
+        "size": 12437107,
+        "source": "components/google-cloud-sdk-local-extract-darwin-arm-20230120151534.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5649,16 +5711,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221017194419,
-        "version_string": "1.5.5"
+        "build_number": 20230120151534,
+        "version_string": "1.5.7"
       }
     },
     {
       "data": {
-        "checksum": "cf830f3d15a84f86b06ae0a7ab3d823eaa97bded1266e87c2a8f066c9c6e1434",
-        "contents_checksum": "f3a7861667714f40ffea9ac63daca7b7b276ccadc8fe75a754e7f7705ce596ca",
-        "size": 12442952,
-        "source": "components/google-cloud-sdk-local-extract-darwin-x86_64-20221017194419.tar.gz",
+        "checksum": "595652bb6c0e9a6289e69ccd7e0a6495fa7da4d6cf1fb8f51a663d4a161360b5",
+        "contents_checksum": "63f96cc55f8f0ac56f3f093d3ab5420b49521a00216f07d1701c1e245627c7b2",
+        "size": 12908644,
+        "source": "components/google-cloud-sdk-local-extract-darwin-x86_64-20230120151534.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5682,16 +5744,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221017194419,
-        "version_string": "1.5.5"
+        "build_number": 20230120151534,
+        "version_string": "1.5.7"
       }
     },
     {
       "data": {
-        "checksum": "eaeb8918b708ea1f8cc77802b7d332ad27dc1b7b5ee80ec6720a3b66a30eb3e3",
-        "contents_checksum": "190437bebef6ea96e2f2041f43cbe3a5929166065406be6b21b7ef8eb884681d",
-        "size": 11881422,
-        "source": "components/google-cloud-sdk-local-extract-linux-arm-20221017194419.tar.gz",
+        "checksum": "3ee8015504e83a35d3653eac04706123f9953a5ac852fd56a480e54670590c67",
+        "contents_checksum": "8b8d6fa979547efd7c7cc3e7a2e59070982ddc37cdfd66dc8c8a3571be2ae334",
+        "size": 12264536,
+        "source": "components/google-cloud-sdk-local-extract-linux-arm-20230120151534.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5715,16 +5777,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221017194419,
-        "version_string": "1.5.5"
+        "build_number": 20230120151534,
+        "version_string": "1.5.7"
       }
     },
     {
       "data": {
-        "checksum": "c3b6dcae42a57927310ba708b20e5ae682a76ef781a30f1a20fbb7dbe5233812",
-        "contents_checksum": "d55acff5e2879f0099e6531fab4d5ee6bb421c86f912c9ed89f91cc3ac671cca",
-        "size": 14101029,
-        "source": "components/google-cloud-sdk-local-extract-linux-x86_64-20221017194419.tar.gz",
+        "checksum": "dd98a2e8e6eebfc80fa46a3b4e301db75705cb6824ef4fecd8a1742e8f6bf6a3",
+        "contents_checksum": "0f5b2c42e4d2be977dcb8ee0382f487473b6f293de12f669511c0182429a2c7e",
+        "size": 14599545,
+        "source": "components/google-cloud-sdk-local-extract-linux-x86_64-20230120151534.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5748,8 +5810,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221017194419,
-        "version_string": "1.5.5"
+        "build_number": 20230120151534,
+        "version_string": "1.5.7"
       }
     },
     {
@@ -5980,15 +6042,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.27.0"
+        "version_string": "1.29.0"
       }
     },
     {
       "data": {
-        "checksum": "5a63b4052f5892e5723d62b812eea09d4bb20218e1c8986527c218b7e0e5b2b2",
-        "contents_checksum": "98639bbd563712ce9ac35a72de5382da64af64783a8adc5986dfd01367928015",
-        "size": 31131878,
-        "source": "components/google-cloud-sdk-minikube-darwin-arm-20220923141408.tar.gz",
+        "checksum": "4ea0b739eb65fcf33b30d91dbc9faf00b4a32d57e50a20d210ec3c643fd0030c",
+        "contents_checksum": "8a085a785886f0674b1b16cf3498918433cf45b4a40ccca6bdf94dfa423bf582",
+        "size": 32825665,
+        "source": "components/google-cloud-sdk-minikube-darwin-arm-20230130152419.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6012,16 +6074,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220923141408,
-        "version_string": "1.27.0"
+        "build_number": 20230130152419,
+        "version_string": "1.29.0"
       }
     },
     {
       "data": {
-        "checksum": "1f58909a020d0a8a1ff3aa20dd71cd0148cf16adf323230ddb35e91421945afc",
-        "contents_checksum": "847392870c71810c7f038f2da223e5162cd58a2e4b277e04b03839cd89f12d55",
-        "size": 32365761,
-        "source": "components/google-cloud-sdk-minikube-darwin-x86_64-20220923141408.tar.gz",
+        "checksum": "27237e4e99ad9ac791e87fbee351ef9508646877666eac8e8a7faa243f914748",
+        "contents_checksum": "213568c7c35f279849046e215835f0df4822a21a81ac2d213d7097b96dfe4e7b",
+        "size": 34129820,
+        "source": "components/google-cloud-sdk-minikube-darwin-x86_64-20230130152419.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6045,16 +6107,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220923141408,
-        "version_string": "1.27.0"
+        "build_number": 20230130152419,
+        "version_string": "1.29.0"
       }
     },
     {
       "data": {
-        "checksum": "e4d3268beb0091f8431d85b260381cd5204c891b54feba5410dcc6738f767a12",
-        "contents_checksum": "f217a95d3c5ebb18055d48b9b7aa278a0211914591bc01366a53b6eb4bcaddc2",
-        "size": 30626509,
-        "source": "components/google-cloud-sdk-minikube-linux-arm-20220923141408.tar.gz",
+        "checksum": "db8df83660a68a2aa7e5367382ac7e32e66bfee34cc00a9d92ce9ed11a5180cb",
+        "contents_checksum": "90c2a28e55e7481ac9d0c22cb413c8a867130a23710d45d8d78236e5c15a3f0b",
+        "size": 32276350,
+        "source": "components/google-cloud-sdk-minikube-linux-arm-20230130152419.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6078,16 +6140,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220923141408,
-        "version_string": "1.27.0"
+        "build_number": 20230130152419,
+        "version_string": "1.29.0"
       }
     },
     {
       "data": {
-        "checksum": "c41f2b5b94a91b4d712fe68bb9ee84a81c0afc862b71c71cd68c55b822781faa",
-        "contents_checksum": "89cff2f8b843db2a4b411cc8593e4bf623a9c2fdd89fc63f1e42eb9dd2bc9263",
-        "size": 32992037,
-        "source": "components/google-cloud-sdk-minikube-linux-x86_64-20220923141408.tar.gz",
+        "checksum": "29c988a8465d62ecc9fc349ccc08434d2dbe2371c135efc073bfd47478d5df04",
+        "contents_checksum": "a02dd25832f1694763d660d4174fe3acb81c0fbf3b6e33887107e273103ce3f0",
+        "size": 34747405,
+        "source": "components/google-cloud-sdk-minikube-linux-x86_64-20230130152419.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6111,16 +6173,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220923141408,
-        "version_string": "1.27.0"
+        "build_number": 20230130152419,
+        "version_string": "1.29.0"
       }
     },
     {
       "data": {
-        "checksum": "4461b0d6dce2ad476d7c40c3bd55a13855a6f3cffb21b4dc22728f36cb6fce13",
-        "contents_checksum": "b05dcba039ce63ec98e9a42da93f262246e7d0b775f87b5823a37a78dc937305",
-        "size": 32922362,
-        "source": "components/google-cloud-sdk-minikube-windows-x86_64-20220923141408.tar.gz",
+        "checksum": "3e52bad758b1183061f44b25d5f888b49ff28760a72e153097d88e8939dbe2eb",
+        "contents_checksum": "4a8e3af29021959409e6dcdab134856d19870413d5ab45fa6b4d39d86ac93e05",
+        "size": 34656565,
+        "source": "components/google-cloud-sdk-minikube-windows-x86_64-20230130152419.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6144,8 +6206,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220923141408,
-        "version_string": "1.27.0"
+        "build_number": 20230130152419,
+        "version_string": "1.29.0"
       }
     },
     {
@@ -6173,15 +6235,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.13.1-rc.4"
+        "version_string": "1.14.3-rc.3"
       }
     },
     {
       "data": {
-        "checksum": "919f6d57b9cc7703d473b550d7763a7ab5de3e4f3dc73b74f5293dc598aa3a6e",
-        "contents_checksum": "d5700a64c0d8d847f9dba6dd5936727780a9bffbd85203e4b88adb816d2a6f24",
-        "size": 25597173,
-        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20221028134157.tar.gz",
+        "checksum": "9ed3de22e3a5849eaf819ab8c80065798546f544024b6d7612bf570cb5c62848",
+        "contents_checksum": "cdaed43f8af47e99efe92056d25b39991a8cc70f249c0421920cac25623f46e9",
+        "size": 25815404,
+        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6205,16 +6267,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221028134157,
-        "version_string": "1.13.1-rc.4"
+        "build_number": 20230324213959,
+        "version_string": "1.14.3-rc.3"
       }
     },
     {
       "data": {
-        "checksum": "e5b64579c912b86dab8ba1cd196107c3c65d4adfe189c67c26356c8f289fb727",
-        "contents_checksum": "0cf2e3754303d6f9e741db1757b7e567c009c76d7b069a4e21c9b3c8c48169c4",
-        "size": 26198536,
-        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20221028134157.tar.gz",
+        "checksum": "a9eb55c70921c2139c0219c740580c42ae297b6af0a713e49b63545feacc794c",
+        "contents_checksum": "791ba29ec03a2245ac861ff1c11d7f813b0cd6566256d55a79d8266f07b41719",
+        "size": 26468945,
+        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6238,8 +6300,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221028134157,
-        "version_string": "1.13.1-rc.4"
+        "build_number": 20230324213959,
+        "version_string": "1.14.3-rc.3"
       }
     },
     {
@@ -6450,10 +6512,10 @@
     },
     {
       "data": {
-        "checksum": "dbbe307e52c01e3eedcd35289294dc59fc5c0c8657910b601052adc48b407390",
-        "contents_checksum": "decda81656821c8e576718753c79ddac1a61659a2db05f0769d1bc1c172fd255",
-        "size": 65403474,
-        "source": "components/google-cloud-sdk-pubsub-emulator-20221028134157.tar.gz",
+        "checksum": "3f12deb9f7fb03cba0f3bab7f1894d98b70003900b5e2d0457a82e213f919c1d",
+        "contents_checksum": "6092247b6a05e29e853c83ba123ceed9190f0435f8bcf9b1dea240515f18c3f9",
+        "size": 69647459,
+        "source": "components/google-cloud-sdk-pubsub-emulator-20230317195124.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6470,8 +6532,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20221028134157,
-        "version_string": "0.7.1"
+        "build_number": 20230317195124,
+        "version_string": "0.8.1"
       }
     },
     {
@@ -6505,15 +6567,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.39.3"
+        "version_string": "2.2.0"
       }
     },
     {
       "data": {
-        "checksum": "ce69ca86d5eff5a57834e755eb38633c2ea7d157d0ccd751f8fe551677752d15",
-        "contents_checksum": "8a479e60cd6974f9e8242ef37b32976d870a2fa3ef6c5f765818d2609180f001",
-        "size": 20407978,
-        "source": "components/google-cloud-sdk-skaffold-darwin-arm-20221017194419.tar.gz",
+        "checksum": "b9b59001689844455aa32ec96c640dba5735173af66b97ea402bae8ae027f8de",
+        "contents_checksum": "1791d865c984e03c4191059b725250e30d43b4e7f1c5f09770ce978f3bbde75a",
+        "size": 22766948,
+        "source": "components/google-cloud-sdk-skaffold-darwin-arm-20230310163703.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6538,16 +6600,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221017194419,
-        "version_string": "1.39.3"
+        "build_number": 20230310163703,
+        "version_string": "2.2.0"
       }
     },
     {
       "data": {
-        "checksum": "002fb4c16056cb83bfcb421a7a86a7743101d336706067d5943b7dc54fa73c35",
-        "contents_checksum": "4e6d9e834ba767d943bb5f7c155b01bb2abb4f1e6b91c4d6b7f773bd621384ac",
-        "size": 22301645,
-        "source": "components/google-cloud-sdk-skaffold-darwin-x86_64-20221017194419.tar.gz",
+        "checksum": "aafd765077e12d0cf0538e59aeaa085484cdbff9fec07141463947713448a174",
+        "contents_checksum": "5adffa90737720264f1c24349d96f39e2cbf2038f7d53f82365aa690360047ac",
+        "size": 24854301,
+        "source": "components/google-cloud-sdk-skaffold-darwin-x86_64-20230310163703.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6572,16 +6634,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221017194419,
-        "version_string": "1.39.3"
+        "build_number": 20230310163703,
+        "version_string": "2.2.0"
       }
     },
     {
       "data": {
-        "checksum": "c6c113a2a6bacb5dbdf81883ff0f396355bcc0f513b7f8e840f6fce9891eb335",
-        "contents_checksum": "b00d644610c20a4a52ff196bb453bc4ebbb50b7376c8c474ccab798cd3a527f7",
-        "size": 18775153,
-        "source": "components/google-cloud-sdk-skaffold-linux-arm-20221017194419.tar.gz",
+        "checksum": "9c99d844f0fe12b8f978cd0a3e3e559d2683204816f3c697bb5fcd98119db27a",
+        "contents_checksum": "60e8f9ea27e7b6069aec9c27225d78acdd18006be5f2f2375d878dd27287acfe",
+        "size": 20894227,
+        "source": "components/google-cloud-sdk-skaffold-linux-arm-20230310163703.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6606,16 +6668,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221017194419,
-        "version_string": "1.39.3"
+        "build_number": 20230310163703,
+        "version_string": "2.2.0"
       }
     },
     {
       "data": {
-        "checksum": "5d1d6a4ed9972867c549a20ca17a294a768c186e7311fa1b32bf289d5a3437b4",
-        "contents_checksum": "d44c7f453fc92ef568ad00605704ade6b7d1f394bd93dd5deabcbe050436947a",
-        "size": 20679136,
-        "source": "components/google-cloud-sdk-skaffold-linux-x86_64-20221017194419.tar.gz",
+        "checksum": "bc105b801f07b7ec40fdf21a6cbda74b0296ef393499591945d52a30b7048a1b",
+        "contents_checksum": "4d806d68d659adca5afeda4f874ac7570b4689552da06818f70d0d4585243334",
+        "size": 23019290,
+        "source": "components/google-cloud-sdk-skaffold-linux-x86_64-20230310163703.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6640,16 +6702,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221017194419,
-        "version_string": "1.39.3"
+        "build_number": 20230310163703,
+        "version_string": "2.2.0"
       }
     },
     {
       "data": {
-        "checksum": "a31fe5bed08fd4ad51c031f40077c46c4b3637e700f44af6ed0777609b698b4a",
-        "contents_checksum": "02eaf837addd1c72169f8d0b1ae5039dccd996ab76a083976fa2c98fd8a331ff",
-        "size": 20782915,
-        "source": "components/google-cloud-sdk-skaffold-windows-x86_64-20221017194419.tar.gz",
+        "checksum": "a43c732a5a7187e5220158a5e6eab72ef5f26dffc1084a6c1ff8076c012071c3",
+        "contents_checksum": "27d3c2fde09d868bcceac3019b23f0b1ba149881ba34efc230280db4bacba690",
+        "size": 23127429,
+        "source": "components/google-cloud-sdk-skaffold-windows-x86_64-20230310163703.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6674,8 +6736,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20221017194419,
-        "version_string": "1.39.3"
+        "build_number": 20230310163703,
+        "version_string": "2.2.0"
       }
     },
     {
@@ -6761,15 +6823,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.8.0"
+        "version_string": "0.10.0"
       }
     },
     {
       "data": {
-        "checksum": "1af17af4f14968cfe08746e242b1372e813d6e26c5b44f883e0f75bbb222aa99",
-        "contents_checksum": "4935394ebd0bd00400c1a942255cb4cf471957825c9f4b8ee0cecccb13b7a105",
-        "size": 54037009,
-        "source": "components/google-cloud-sdk-terraform-tools-darwin-arm-20220930201803.tar.gz",
+        "checksum": "6e5d33a5a4b520abc2122b122440ecba04ea706113dcee6e1fdc7d6f013488cc",
+        "contents_checksum": "c2606d461eecaf0b025bd3a67be4f7ddbc184344add3937c7c8b8d2aa79bac94",
+        "size": 62523112,
+        "source": "components/google-cloud-sdk-terraform-tools-darwin-arm-20230130152419.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6793,16 +6855,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220930201803,
-        "version_string": "0.8.0"
+        "build_number": 20230130152419,
+        "version_string": "0.10.0"
       }
     },
     {
       "data": {
-        "checksum": "b8fb240838ed340c9ee5a0c40701a891851501599eb66f0ba424f9d654442be1",
-        "contents_checksum": "6ac3b7cc4d673de46c3f16e7b34235c95eb4c2d88cf4edc5c48b19eb9ab0f953",
-        "size": 56276984,
-        "source": "components/google-cloud-sdk-terraform-tools-darwin-x86_64-20220930201803.tar.gz",
+        "checksum": "f7bbb8db3b50cc359d8bcf539b249fd151cfcea79ede2eee6ef40fd856f2ee0b",
+        "contents_checksum": "d7faebbd834af2d8fbd5f95c32985badea6f43a8125b7f5b47469d772afbf553",
+        "size": 65091830,
+        "source": "components/google-cloud-sdk-terraform-tools-darwin-x86_64-20230130152419.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6826,8 +6888,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220930201803,
-        "version_string": "0.8.0"
+        "build_number": 20230130152419,
+        "version_string": "0.10.0"
       }
     },
     {
@@ -6865,10 +6927,10 @@
     },
     {
       "data": {
-        "checksum": "4627d1c93aa93e25fdb09768d135f52f66f8fdce026c3593d51af07abd6a4c1b",
-        "contents_checksum": "d3193e52e87303dc02628eadea9957bc455330aa7126bb9840ba4f5a64b290f0",
-        "size": 55917881,
-        "source": "components/google-cloud-sdk-terraform-tools-linux-x86_64-20220930201803.tar.gz",
+        "checksum": "6202937ea59761a2650923996de3a21ad7e63a1d58ee142465c2d037f46f1ee9",
+        "contents_checksum": "b122929069594a960e97cebcceca1a01a43aca8dc5a9de067978f285c558dd95",
+        "size": 64717153,
+        "source": "components/google-cloud-sdk-terraform-tools-linux-x86_64-20230130152419.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6892,16 +6954,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220930201803,
-        "version_string": "0.8.0"
+        "build_number": 20230130152419,
+        "version_string": "0.10.0"
       }
     },
     {
       "data": {
-        "checksum": "35b38bb613a2ed5b1655e2f630d19c10bdce079d68dbb5eeb7f2b24beceb1403",
-        "contents_checksum": "155512a9cd59aa3aa041e6daf1f46cef6a9cd94c6712d996a10697509d938eae",
-        "size": 55923018,
-        "source": "components/google-cloud-sdk-terraform-tools-windows-x86_64-20220930201803.tar.gz",
+        "checksum": "81a3f5f502bd8ea2b9ef2fee33c4b00bfe9e21a67e659c8efb2819930fcfe20d",
+        "contents_checksum": "f80c58c95c0093fbef5f4f6f9e8876a22d733ef5492d1f9236341397b5799c51",
+        "size": 64699952,
+        "source": "components/google-cloud-sdk-terraform-tools-windows-x86_64-20230130152419.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6925,16 +6987,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220930201803,
-        "version_string": "0.8.0"
+        "build_number": 20230130152419,
+        "version_string": "0.10.0"
       }
     },
     {
       "data": {
-        "checksum": "bbf30eb776319be379ea6f466f5cfcec876331db49d729dffb32ee9552c9358b",
-        "contents_checksum": "6f0c3e2a7c96c6cc982348127d2dcf0e8740ff0312194ef74a2e450bbbe2376f",
-        "size": 36573482,
-        "source": "components/google-cloud-sdk-tests-20221028134157.tar.gz",
+        "checksum": "baef1cb23fbbcb6ea59128acf39fa82d40b920b6e9e445a131026baff61b7e62",
+        "contents_checksum": "e45b545e37843251cc469789ade92922e370e30dcb7d558ed23218ea68bbb92f",
+        "size": 37458368,
+        "source": "components/google-cloud-sdk-tests-20230324213959.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6951,8 +7013,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20221028134157,
-        "version_string": "2022.10.28"
+        "build_number": 20230324213959,
+        "version_string": "2023.03.24"
       }
     }
   ],
@@ -6971,11 +7033,11 @@
   ],
   "post_processing_command": "components post-process",
   "release_notes_url": "RELEASE_NOTES",
-  "revision": 20221101212107,
+  "revision": 20230324213959,
   "schema_version": {
     "no_update": false,
     "url": "https://dl.google.com/dl/cloudsdk/channels/rapid/google-cloud-sdk.tar.gz",
     "version": 3
   },
-  "version": "408.0.1"
+  "version": "424.0.0"
 }
diff --git a/pkgs/tools/admin/google-cloud-sdk/data.nix b/pkgs/tools/admin/google-cloud-sdk/data.nix
index d054459d42d5..e7d0e2782d1b 100644
--- a/pkgs/tools/admin/google-cloud-sdk/data.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/data.nix
@@ -1,32 +1,32 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "408.0.1";
+  version = "424.0.0";
   googleCloudSdkPkgs = {
     x86_64-linux =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-408.0.1-linux-x86_64.tar.gz";
-        sha256 = "0m8zbyavvzdg2bjiafz3qdl50ss0fx4z3gf06mvcx9hzikzw31yl";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-424.0.0-linux-x86_64.tar.gz";
+        sha256 = "063bd6994c2z43s8ap47sgzw9dhvzw4m0gb2jw7jwd93dxi3kv8z";
       };
     x86_64-darwin =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-408.0.1-darwin-x86_64.tar.gz";
-        sha256 = "1d4shdqaqhah28qcdalgqhc2hlh8p12ymslp2kdq3g6g34hlka2r";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-424.0.0-darwin-x86_64.tar.gz";
+        sha256 = "01a870vi591llsvn2a9bgcpikyylgh0arpx5s8dhvxafdlpf67mw";
       };
     aarch64-linux =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-408.0.1-linux-arm.tar.gz";
-        sha256 = "0djaq9i9dfggg3fzlqkghb0ccicxc5n78phxfa2mda9vvgvn2zn3";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-424.0.0-linux-arm.tar.gz";
+        sha256 = "021w871qdd2iiqmzpdmmfcybbq0hs5q1nismyp71bbrqgxfp0jk7";
       };
     aarch64-darwin =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-408.0.1-darwin-arm.tar.gz";
-        sha256 = "0sf9j37i5pch37iz470hwqw3pcwlzw3kiryfqr4nisavm9f1i624";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-424.0.0-darwin-arm.tar.gz";
+        sha256 = "0l6ig8pa19sn5jsm4p76g410704qq9ac7gclqysa3ksm5dk9p3fg";
       };
     i686-linux =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-408.0.1-linux-x86.tar.gz";
-        sha256 = "01y2g92qkbvaj93js49i8z8hjw3qhabj092zn8ngcfnvlcmb9x49";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-424.0.0-linux-x86.tar.gz";
+        sha256 = "1bvc28zmd0r942b3vk903x42d156rf26mhaml93prn2plvs3xxkg";
       };
   };
 }
diff --git a/pkgs/tools/admin/google-cloud-sdk/update.sh b/pkgs/tools/admin/google-cloud-sdk/update.sh
index a9ed0a472277..1309ff63fc35 100755
--- a/pkgs/tools/admin/google-cloud-sdk/update.sh
+++ b/pkgs/tools/admin/google-cloud-sdk/update.sh
@@ -6,7 +6,7 @@ BASE_URL="$CHANNEL_URL/downloads/google-cloud-sdk"
 
 # Version of Google Cloud SDK from
 # https://cloud.google.com/sdk/docs/release-notes
-VERSION="408.0.1"
+VERSION="424.0.0"
 
 function genMainSrc() {
     local url="${BASE_URL}-${VERSION}-${1}-${2}.tar.gz"
