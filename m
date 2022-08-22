From: "Mrinal Purohit" <github@mrinalpurohit.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: 397.0.0 -> 400.0.0
Date: Mon, 22 Aug 2022 05:48:34 +0000
Message-ID: <187827.patch.8949a6c91e3a@nixpkgs.nixlore.dev>
In-Reply-To: <187827@nixpkgs.nixlore.dev>
References: <187827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187827/commits/8949a6c91e3aa0ef88d9fb9211279c8aca8b6475
X-GitHub-Login: iAmMrinal0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../admin/google-cloud-sdk/components.json    | 674 ++++++++----------
 pkgs/tools/admin/google-cloud-sdk/data.nix    |  22 +-
 pkgs/tools/admin/google-cloud-sdk/update.sh   |   4 +-
 3 files changed, 302 insertions(+), 398 deletions(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/components.json b/pkgs/tools/admin/google-cloud-sdk/components.json
index f1c51c68d2f0..114f7ac9832e 100644
--- a/pkgs/tools/admin/google-cloud-sdk/components.json
+++ b/pkgs/tools/admin/google-cloud-sdk/components.json
@@ -5,7 +5,7 @@
         "checksum": "5a65179c291bc480696ca323d2f8c4874985458303eff8f233e16cdca4e88e6f",
         "contents_checksum": "038c999c7a7d70d5133eab7dc5868c4c3d0358431dad250f9833306af63016c8",
         "size": 800,
-        "source": "components/google-cloud-sdk-alpha-20220805142045.tar.gz",
+        "source": "components/google-cloud-sdk-alpha-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -22,8 +22,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
-        "version_string": "2022.08.05"
+        "build_number": 20220826172526,
+        "version_string": "2022.08.26"
       }
     },
     {
@@ -258,15 +258,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.2.28"
+        "version_string": "0.2.29"
       }
     },
     {
       "data": {
-        "checksum": "9e6a78c4747f425c93933e61635a2caf7685ae750adc065bf1ddd70f018e3f29",
-        "contents_checksum": "bc2e1ce26d099e6b384b732e452e3c784cfc234a96292c446bd6856bce555337",
-        "size": 48898452,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-arm-20220617150114.tar.gz",
+        "checksum": "fabc991c7062d5ed4a6a47b07d3d0df48d73ce9cb735669bff61ac47978a83bf",
+        "contents_checksum": "b1745cda5487946233037c255be45772359cb4528c6e377572f272d54690ad07",
+        "size": 38384521,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-arm-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -290,8 +290,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220617150114,
-        "version_string": "0.2.28"
+        "build_number": 20220826172526,
+        "version_string": "0.2.29"
       }
     },
     {
@@ -329,10 +329,10 @@
     },
     {
       "data": {
-        "checksum": "d4c9ff15fac4fa8ad75c3dd972b0271b073999ead2ddd8f5881a6e2cf271f1a5",
-        "contents_checksum": "50a63d70cb7ee41503ee66649ab65d1a18eea756a67a674a0ea1eae54b1240dc",
-        "size": 50295536,
-        "source": "components/google-cloud-sdk-anthoscli-darwin-x86_64-20220617150114.tar.gz",
+        "checksum": "7cd59b072d20ded27f23de1aed2099166545a70d842bd64b9a9eec0334f2f77f",
+        "contents_checksum": "a081aa483ed258458731925ce16ac05986d096d820ff788efbc365b51aea9c72",
+        "size": 39732026,
+        "source": "components/google-cloud-sdk-anthoscli-darwin-x86_64-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -356,16 +356,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220617150114,
-        "version_string": "0.2.28"
+        "build_number": 20220826172526,
+        "version_string": "0.2.29"
       }
     },
     {
       "data": {
-        "checksum": "95410d27b5d587ba3388b9f38c328a358b292df154008480189a3e21a542f204",
-        "contents_checksum": "654021667b0b0be6df14e3df31f57c5374b2291670172bd9dd83c05606fce1d5",
-        "size": 46826425,
-        "source": "components/google-cloud-sdk-anthoscli-linux-arm-20220617150114.tar.gz",
+        "checksum": "f32237a7cb8c23e20e6f5152528cd3a360922e65c1faded775ce7d07d41eb83e",
+        "contents_checksum": "7ad664a7d166c4c9a78900a4bffdcc2a6be896dc43fe6c8497b959dde839052e",
+        "size": 36753991,
+        "source": "components/google-cloud-sdk-anthoscli-linux-arm-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -389,16 +389,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220617150114,
-        "version_string": "0.2.28"
+        "build_number": 20220826172526,
+        "version_string": "0.2.29"
       }
     },
     {
       "data": {
-        "checksum": "4aa7db2210073b098e96a550a2fd8148ca57d7ec9f9f4d6290faffee52390d5f",
-        "contents_checksum": "1dc52de4cfd28caa1218869a997759f5f7e3a41b5fab7802155cec397b914125",
-        "size": 47889870,
-        "source": "components/google-cloud-sdk-anthoscli-linux-x86-20220617150114.tar.gz",
+        "checksum": "baedcbb10fdb6ad12b71272baba20b1d9fff1919a564a00c5996702d107d85f7",
+        "contents_checksum": "91210a441053a1f728f797a7b194b783409386c201ab0d4523f7930c9df2d31c",
+        "size": 37605769,
+        "source": "components/google-cloud-sdk-anthoscli-linux-x86-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -422,16 +422,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220617150114,
-        "version_string": "0.2.28"
+        "build_number": 20220826172526,
+        "version_string": "0.2.29"
       }
     },
     {
       "data": {
-        "checksum": "3f51ff8c11103daa5e771ca5152ac77c3243d24cbb7157807d13b4b4b07308d7",
-        "contents_checksum": "2c5e0483a0e2d2f54563b4fb37f10499c0fcd0197c62b2e62be03be2109c7874",
-        "size": 49978629,
-        "source": "components/google-cloud-sdk-anthoscli-linux-x86_64-20220617150114.tar.gz",
+        "checksum": "df9cddc4e8910e15814d39b3d115fe81f643fc60ea94ca95dee4a4a0edaf6380",
+        "contents_checksum": "5417f9a7a3d8d7eba246eb53b0e1dab267e024595e6c8d06614ee31f113865d2",
+        "size": 39436637,
+        "source": "components/google-cloud-sdk-anthoscli-linux-x86_64-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -455,16 +455,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220617150114,
-        "version_string": "0.2.28"
+        "build_number": 20220826172526,
+        "version_string": "0.2.29"
       }
     },
     {
       "data": {
-        "checksum": "a343d442a43feb9f9500b3cd9d4f57a7a1e7bf32e8d6505316a6cc0982d37ba3",
-        "contents_checksum": "cacbe5eb27fd9383ff8c7db63ae089f2b2cb5480102066043cf8cdcb61483dff",
-        "size": 48905650,
-        "source": "components/google-cloud-sdk-anthoscli-windows-x86-20220617150114.tar.gz",
+        "checksum": "e8960aac697fbd2778870abb8ba49e793c17c65bf1a402df2405f1a26874bfdc",
+        "contents_checksum": "4544b4b3c1cd6198dd738b353401fee9cbb07a3020037a7723653dc60a075417",
+        "size": 38474753,
+        "source": "components/google-cloud-sdk-anthoscli-windows-x86-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -488,16 +488,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220617150114,
-        "version_string": "0.2.28"
+        "build_number": 20220826172526,
+        "version_string": "0.2.29"
       }
     },
     {
       "data": {
-        "checksum": "d012a903e88f92e6a1638f396d05cfb7ae592f79c388d84d2ac559fa9fd8b74c",
-        "contents_checksum": "d0d54c5ac6c2f1b6109a28b6ae29e327082d35259db4d84aed9ca90605841b81",
-        "size": 49983739,
-        "source": "components/google-cloud-sdk-anthoscli-windows-x86_64-20220617150114.tar.gz",
+        "checksum": "604b6baea3ee3c77e1efbfdd11b22fb19db6bf5f947fe382bbbda3cab7550a10",
+        "contents_checksum": "87a3f95a200facfcc936c1f2a404800a9187acdc6392d1a44800414ef61b2eb3",
+        "size": 39482646,
+        "source": "components/google-cloud-sdk-anthoscli-windows-x86_64-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -521,8 +521,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220617150114,
-        "version_string": "0.2.28"
+        "build_number": 20220826172526,
+        "version_string": "0.2.29"
       }
     },
     {
@@ -1020,10 +1020,10 @@
     },
     {
       "data": {
-        "checksum": "975bcefab33d4e48823a743fbfd727033e47635639768354bc3151ffa962b49b",
-        "contents_checksum": "1b13d5c165be0138d5c94024129d36373442ae1f86a8f0745a43375fd3ef9ad3",
-        "size": 53824926,
-        "source": "components/google-cloud-sdk-app-engine-java-20220722145557.tar.gz",
+        "checksum": "e650804080d747f02c46b8b96d7e47aaa1aeed762da10725a558a3c9226f57b4",
+        "contents_checksum": "6c4ec2d67682d146f06aaddaafd1f568b3aacba413f0fd42b83cf41e1c8616ed",
+        "size": 53827944,
+        "source": "components/google-cloud-sdk-app-engine-java-20220819155753.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1041,8 +1041,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20220722145557,
-        "version_string": "1.9.98"
+        "build_number": 20220819155753,
+        "version_string": "1.9.98.1"
       }
     },
     {
@@ -1142,10 +1142,10 @@
     },
     {
       "data": {
-        "checksum": "bfff4dc45ced105e5010076dfea392f3d6a5e14a8c5289a8b2af77db2fe9632f",
-        "contents_checksum": "0438831ce5792c465cc5e704862dbe55d29cf2c529ca656070854d6c7f945f8c",
-        "size": 8153872,
-        "source": "components/google-cloud-sdk-app-engine-python-20220401142023.tar.gz",
+        "checksum": "c6b1aeadabd28412ae830a18a06d23dbb3478cab8a3910d7b6eee6d6510e8d9c",
+        "contents_checksum": "405f37fbacbc8e2d9f5b0c88378b927cd62fcd6a6eb6d165478eb73821aea935",
+        "size": 9044876,
+        "source": "components/google-cloud-sdk-app-engine-python-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1164,8 +1164,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20220401142023,
-        "version_string": "1.9.100"
+        "build_number": 20220826172526,
+        "version_string": "1.9.101"
       }
     },
     {
@@ -1432,7 +1432,7 @@
         "checksum": "707d412854a14450b4fddee199d258e75946fe51b44eb2980c8cd7e274c15760",
         "contents_checksum": "0b4e9d8e6394dc841aece07ca4da91920a460cbd7ec22495be4a2b4f46635b4d",
         "size": 797,
-        "source": "components/google-cloud-sdk-beta-20220805142045.tar.gz",
+        "source": "components/google-cloud-sdk-beta-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1449,8 +1449,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
-        "version_string": "2022.08.05"
+        "build_number": 20220826172526,
+        "version_string": "2022.08.26"
       }
     },
     {
@@ -1765,10 +1765,10 @@
     },
     {
       "data": {
-        "checksum": "00ee91abb4d06c1bd3e61b621a5139dbc0358629223010503b8513ae720f83c9",
-        "contents_checksum": "4e9be9dfb23ff2071f8a51128a4e84cad77fb0ce5befa1ffd875ea0aa2a1bea0",
-        "size": 1630286,
-        "source": "components/google-cloud-sdk-bq-20220610143733.tar.gz",
+        "checksum": "81e8b301e5f04c691ccc32b422bd5b515f58a83c61ffcc02eb0f727368ab74af",
+        "contents_checksum": "de1b4b7eb575cc2af80471030289edae18d4fbdda140df61864c4f85ec97f656",
+        "size": 1649904,
+        "source": "components/google-cloud-sdk-bq-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -1787,7 +1787,7 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20220610143733,
+        "build_number": 20220826172526,
         "version_string": "2.0.75"
       }
     },
@@ -3152,15 +3152,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.91.0"
+        "version_string": "1.92.0"
       }
     },
     {
       "data": {
-        "checksum": "8a5c84aaa997c0fce5abc3080b49d0385f20d17b72d7467d7718eb1de291e172",
-        "contents_checksum": "f5b1d75e99ddf0cd2d2700e140bb9a8725bb5353ddd57dfed46528edfa82352a",
-        "size": 58043186,
-        "source": "components/google-cloud-sdk-config-connector-darwin-arm-20220805142045.tar.gz",
+        "checksum": "e69ad0ad6158e75c1a5e50cbd6e47712ae1333466e98fa0e38360388a7741397",
+        "contents_checksum": "887b9e9f94fb330ce38b71e63563b43a2b3625090ca97df01c395f1a170f1f0b",
+        "size": 58031942,
+        "source": "components/google-cloud-sdk-config-connector-darwin-arm-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3184,16 +3184,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
-        "version_string": "1.91.0"
+        "build_number": 20220826172526,
+        "version_string": "1.92.0"
       }
     },
     {
       "data": {
-        "checksum": "26d1826db0040b76e6143a3c3a85092b64ce3634c55bac41513a16fbc75db1bb",
-        "contents_checksum": "4b4067694172d9c85f722fa75f2c449cd4d67aad192514993c3108cf4d5d8739",
-        "size": 59625932,
-        "source": "components/google-cloud-sdk-config-connector-darwin-x86_64-20220805142045.tar.gz",
+        "checksum": "9bd57dfb4397c571345f275ade22db8bfbf0c7ce1f0766be04033a8d5108d129",
+        "contents_checksum": "e03b352e55adc4f2e70452569f3513e8661cb309cffd804f670c42c8d11b90e7",
+        "size": 59628145,
+        "source": "components/google-cloud-sdk-config-connector-darwin-x86_64-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3217,16 +3217,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
-        "version_string": "1.91.0"
+        "build_number": 20220826172526,
+        "version_string": "1.92.0"
       }
     },
     {
       "data": {
-        "checksum": "974604a14f8ab9d4146cbf3c70b974a7b45eb9f3060de98a3647926ecd675359",
-        "contents_checksum": "31f6186d634e8e7541d1b9a157bb865a6fb259b83b5ada22f6cb6828b871c973",
-        "size": 54420510,
-        "source": "components/google-cloud-sdk-config-connector-linux-arm-20220805142045.tar.gz",
+        "checksum": "6819e1c06d7cee23dee7f278908a2ade370fd3c862c0c3f975d368e6e4face8d",
+        "contents_checksum": "b4f2a75282db97fd5a04fee33d770588ec86e914bb1ac7ef65cabc33c48b028f",
+        "size": 54427844,
+        "source": "components/google-cloud-sdk-config-connector-linux-arm-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3250,16 +3250,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
-        "version_string": "1.91.0"
+        "build_number": 20220826172526,
+        "version_string": "1.92.0"
       }
     },
     {
       "data": {
-        "checksum": "b1a296624de7ced067375268c0796aba27c7250102526e98cf6ef7bd095d80c6",
-        "contents_checksum": "1ad0f7c85b4738ce88dc44020714da73379d45e87079e623ac47ac861f168d94",
-        "size": 59194241,
-        "source": "components/google-cloud-sdk-config-connector-linux-x86_64-20220805142045.tar.gz",
+        "checksum": "16fbc19aa9b3b8d8d9ddffc346f6d7ffe7d20d1ea8a6e3f3f9bab43b2d6e0a11",
+        "contents_checksum": "d40df11cbe34f661b57f9743c7c9bef8a43232ea3b37568debe1fdc5a3c4ab51",
+        "size": 59183027,
+        "source": "components/google-cloud-sdk-config-connector-linux-x86_64-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3283,16 +3283,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
-        "version_string": "1.91.0"
+        "build_number": 20220826172526,
+        "version_string": "1.92.0"
       }
     },
     {
       "data": {
-        "checksum": "2feefddab47150f6bb9a10ad6799f865bc1e1ddaa59b8585b0251e2345b199b4",
-        "contents_checksum": "9493d18fbaadd734d35116b20419e7bbb55c949d1ece5d760ff0d5924ba980d3",
-        "size": 59353671,
-        "source": "components/google-cloud-sdk-config-connector-windows-x86_64-20220805142045.tar.gz",
+        "checksum": "fe8328a8e56d137d50b2db1ddadb5db24fa1b2ce940373556f98d918f2e94f57",
+        "contents_checksum": "1ab0f32fc5cb49579dcd8fa5cdfd525fada6f67817d364a277908c3bac80c963",
+        "size": 59356188,
+        "source": "components/google-cloud-sdk-config-connector-windows-x86_64-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3316,16 +3316,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
-        "version_string": "1.91.0"
+        "build_number": 20220826172526,
+        "version_string": "1.92.0"
       }
     },
     {
       "data": {
-        "checksum": "21664b6bffac84c8239b217e70217850e33331980b62e2531e93c9e737589071",
-        "contents_checksum": "fa7efddd74122403cee90c15c0f6bf4801f3e11b16197b8c79c040a7a28a8cc7",
-        "size": 25447400,
-        "source": "components/google-cloud-sdk-core-20220805142045.tar.gz",
+        "checksum": "67ea11d36e9538cab9ca073ba009e4f4d8bdc74e27417b0833ce49042a268b31",
+        "contents_checksum": "513f4f9f2de029c8056b85991065c9cc55a94244d54dab53427ab86d782a22ed",
+        "size": 25728101,
+        "source": "components/google-cloud-sdk-core-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -3345,8 +3345,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
-        "version_string": "2022.08.05"
+        "build_number": 20220826172526,
+        "version_string": "2022.08.26"
       }
     },
     {
@@ -3416,102 +3416,6 @@
         "version_string": "2021.04.30"
       }
     },
-    {
-      "data": {
-        "checksum": "be642bd7b9efb920807c74e98fbce1510734f6f125177e18d97e4e64bf9d97e6",
-        "contents_checksum": "a0c6cef6ae50c3f9f756a478a837497a6e33ec0ea7c7c01ee73de308263d87f9",
-        "size": 101325922,
-        "source": "components/google-cloud-sdk-dataflow-sql-20180716155816.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "alpha",
-        "core",
-        "dataflow-sql-nix",
-        "dataflow-sql-win"
-      ],
-      "details": {
-        "description": "Dataflow SQL Shell",
-        "display_name": "Dataflow SQL Shell"
-      },
-      "id": "dataflow-sql",
-      "is_configuration": false,
-      "is_hidden": true,
-      "is_required": false,
-      "platform": {},
-      "platform_required": false,
-      "version": {
-        "build_number": 20180716155816,
-        "version_string": "20180711"
-      }
-    },
-    {
-      "data": {
-        "checksum": "85315f1aa4992df190762349d735080dfa74cbb4ba3a9e0e24104df164d6482e",
-        "contents_checksum": "f75bd0240fa748e3f779b7ea4bd19fc7f35ed47fb9eb62705a244c920efd0690",
-        "size": 1839,
-        "source": "components/google-cloud-sdk-dataflow-sql-nix-20220805142045.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "alpha",
-        "core",
-        "dataflow-sql"
-      ],
-      "details": {
-        "description": "Dataflow SQL Shell",
-        "display_name": "Dataflow SQL Shell (Platform Specific)"
-      },
-      "id": "dataflow-sql-nix",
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
-        "build_number": 20220805142045,
-        "version_string": "20180711"
-      }
-    },
-    {
-      "data": {
-        "checksum": "6379500528f324f547d502fe17054f7ee11f4e34fe8cd5e11649a109dfaaf7d9",
-        "contents_checksum": "2822a81f487d4db182c830642336381ec043109ac38cf085fad6b49abeeafc52",
-        "size": 2598,
-        "source": "components/google-cloud-sdk-dataflow-sql-win-20210430141114.tar.gz",
-        "type": "tar"
-      },
-      "dependencies": [
-        "alpha",
-        "core",
-        "dataflow-sql"
-      ],
-      "details": {
-        "description": "Dataflow SQL Shell",
-        "display_name": "Dataflow SQL Shell (Platform Specific)"
-      },
-      "id": "dataflow-sql-win",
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
-        "version_string": "20180711"
-      }
-    },
     {
       "data": {
         "checksum": "14a35a0d77ace272dc527d47da52e8179d108896e0c4ae26fc53ad7823d0ce80",
@@ -4203,10 +4107,10 @@
     },
     {
       "data": {
-        "checksum": "50db9a088c2db1a16fdbe3d293a321e4e79d17c680476abc1b6946b6261ebfd2",
-        "contents_checksum": "ffdaad055d9f57c6b991133fb0bfa0e5a8c55ee937fd7cf4cffae7d8d3e833c2",
-        "size": 11787747,
-        "source": "components/google-cloud-sdk-gcloud-deps-20220729144039.tar.gz",
+        "checksum": "ecc87f105076886c96fa5c3fa0a585c02dad5fc1ee7b3057c77d7734345a89ed",
+        "contents_checksum": "70e95c8c5184e7f15e8806f70d450dec7f5dd34b93254128a3505e78fdaeb0d5",
+        "size": 11787976,
+        "source": "components/google-cloud-sdk-gcloud-deps-20220819155753.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4229,8 +4133,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20220729144039,
-        "version_string": "2022.07.29"
+        "build_number": 20220819155753,
+        "version_string": "2022.08.19"
       }
     },
     {
@@ -4466,10 +4370,10 @@
     },
     {
       "data": {
-        "checksum": "24f72a91f2b4588cad97cfd35534021b920319360fa9f9634ef4479b64312a5f",
-        "contents_checksum": "9ea399de12fab3b13f1ce70b292e08613eb6a862a4380a4ab9f96b4763b87fc6",
-        "size": 5057361,
-        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20220805142045.tar.gz",
+        "checksum": "51bdccd26675d35f001e8cc4559ce94d37c0d40533a3f7510efbbb8a45f3d033",
+        "contents_checksum": "fae4b5a2357238e46e5fb51f936bbc351a7af6871d0c40dfd6138d12c72f6535",
+        "size": 5092288,
+        "source": "components/google-cloud-sdk-gcloud-man-pages-nix-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4494,7 +4398,7 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
+        "build_number": 20220826172526,
         "version_string": ""
       }
     },
@@ -4531,15 +4435,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.2.0"
+        "version_string": "0.3.0"
       }
     },
     {
       "data": {
-        "checksum": "671c488a87f4901023e8d53c6a48b2e95feccf29d1205218a896a297b3c697d3",
-        "contents_checksum": "b354a76976c829c807953730cdb506e01ea591bdd5d4d515879bc0f743e7249c",
-        "size": 3926436,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-arm-20220415194303.tar.gz",
+        "checksum": "f66c589ba9f2e611c5c77b4ea21ba41eb4a07ca2aabdef7af4201eb637feff4d",
+        "contents_checksum": "2c73b10435db08f57f7ddf911bb101d3974ec9fed3a57ae13d50ab75a5cf1ebb",
+        "size": 3889680,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-arm-20220812141601.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4563,16 +4467,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220415194303,
-        "version_string": "0.2.0"
+        "build_number": 20220812141601,
+        "version_string": "0.3.0"
       }
     },
     {
       "data": {
-        "checksum": "13246b33bc9a08cba1e351188c132fec130dbb9699b69b4867dbfde61742809a",
-        "contents_checksum": "cb1344e446dc64eb0d7cad0e8193fb46fd6724de6fabc9e782ffe4b93c9a84e3",
-        "size": 4005591,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-x86_64-20220415194303.tar.gz",
+        "checksum": "49c5f49d271b451ed9eb939b442f88fc28c567076d8b7a9b6e8d2fe80081a405",
+        "contents_checksum": "ce90b98142b6653c887f20173730a1c8858b7831aa621cb61e379c7cf1dda76d",
+        "size": 3966386,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-darwin-x86_64-20220812141601.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4596,16 +4500,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220415194303,
-        "version_string": "0.2.0"
+        "build_number": 20220812141601,
+        "version_string": "0.3.0"
       }
     },
     {
       "data": {
-        "checksum": "d11927a60ab40d5af8c2f350dbf4743234e02396e6700b32bbbfee35713b78d7",
-        "contents_checksum": "abbc8837093fa9c44ba8d8650267311a00b3c177ab008348c923093bf37eba57",
-        "size": 3680423,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-arm-20220415194303.tar.gz",
+        "checksum": "ec442a059ed3bbc214fc28eef3e67970c8c57537afe5583fb783df31450e03ce",
+        "contents_checksum": "2e627bae955f9fd04f838d05c80f01f1e0ccbe41c12a58032710a1881a7c637e",
+        "size": 3647239,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-arm-20220812141601.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4629,16 +4533,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220415194303,
-        "version_string": "0.2.0"
+        "build_number": 20220812141601,
+        "version_string": "0.3.0"
       }
     },
     {
       "data": {
-        "checksum": "61432985d9b2fff2715b0c6b5d4322b886f5e090edc9bec9fc7e1c4524172104",
-        "contents_checksum": "8793c98cda22c6d50af6030058adabf21a5a69bd1ef309a9aaaea8f82a9cc941",
-        "size": 3760097,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86-20220415194303.tar.gz",
+        "checksum": "b9c24a6412285576eea5df768ad6c3f1b7379d361b25a0006a091ab80ecd11e7",
+        "contents_checksum": "c86a99c78078966369fc5882553abb6c66d00994f6c3c002b7c0ad2451afc7f9",
+        "size": 3723418,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86-20220812141601.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4662,16 +4566,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220415194303,
-        "version_string": "0.2.0"
+        "build_number": 20220812141601,
+        "version_string": "0.3.0"
       }
     },
     {
       "data": {
-        "checksum": "77f398eaedda9d6ae7f33a91495f3728089b2e540ea350bac78eee7c894fab69",
-        "contents_checksum": "b8695b9133a150e05b963f7859135ca8ce39d47fbc68f6524f05606e0902ae8a",
-        "size": 4030889,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86_64-20220415194303.tar.gz",
+        "checksum": "3918d66ceea4f1db7070c301a8a285ed6933608240193742d8138b347bee49c5",
+        "contents_checksum": "4a1ad649ae7d6921a719e5d6d9143ba38d1d6a2d68d607e465208aa2ad4dc66a",
+        "size": 3991342,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-linux-x86_64-20220812141601.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4695,16 +4599,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220415194303,
-        "version_string": "0.2.0"
+        "build_number": 20220812141601,
+        "version_string": "0.3.0"
       }
     },
     {
       "data": {
-        "checksum": "aefb869aa6b77a45f811ea3ae73a79df23c701e8ed2d80e65b86e438c2bc21b2",
-        "contents_checksum": "9fcb071624de3ed495b03b999df73b74a80b37d2d04ff8635d67d770285c7e3d",
-        "size": 3747135,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86-20220415194303.tar.gz",
+        "checksum": "53b3d71b89d867c8dfbb8f5bfe3cace6604dfa7e3a0e59bc31716abd28ec2f84",
+        "contents_checksum": "c900aaddc03420b5d851007dfdd8eab66613c6c0602c53c3d6071cf052b162e7",
+        "size": 3708822,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86-20220812141601.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4728,16 +4632,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220415194303,
-        "version_string": "0.2.0"
+        "build_number": 20220812141601,
+        "version_string": "0.3.0"
       }
     },
     {
       "data": {
-        "checksum": "e1dd018badb1e13a94fb288fea9a3c8759e72a2958d45850da12cb8c5efa2393",
-        "contents_checksum": "d750e5aa521dea77b9eb73566a8e4defcaf00f9de35c36a179941cd2c0207486",
-        "size": 4035265,
-        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86_64-20220415194303.tar.gz",
+        "checksum": "ca87b474857f983f7fd58860a6a9f1116309a804da391aec625bf7bd435d2ed4",
+        "contents_checksum": "e84a197d32faf3199d5aaf1badb295725cb5e6ef54bb6df85c6d9a7a219f8f84",
+        "size": 3995999,
+        "source": "components/google-cloud-sdk-gke-gcloud-auth-plugin-windows-x86_64-20220812141601.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4761,16 +4665,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220415194303,
-        "version_string": "0.2.0"
+        "build_number": 20220812141601,
+        "version_string": "0.3.0"
       }
     },
     {
       "data": {
-        "checksum": "75402f8c37812b0c918e2203ada4354a59dbcf7ff21a090fded513e51e6d6e62",
-        "contents_checksum": "f75df7e60be8c0325cc510393e896b1006e4adad99687d9d9d486bc1dc84030b",
-        "size": 16233224,
-        "source": "components/google-cloud-sdk-gsutil-20220719210002.tar.gz",
+        "checksum": "0d5a788c9a2ce8afa11df39ca92395b896c75abc6613aeaa5bf26f11cf500000",
+        "contents_checksum": "c018a70eda52d4d450c0df6d4d0a85cc63b356c6459d0e75ae3154118d0bcda7",
+        "size": 16238934,
+        "source": "components/google-cloud-sdk-gsutil-20220812141601.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -4789,8 +4693,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20220719210002,
-        "version_string": "5.11"
+        "build_number": 20220812141601,
+        "version_string": "5.12"
       }
     },
     {
@@ -5082,10 +4986,10 @@
     },
     {
       "data": {
-        "checksum": "53aae2e2d03d7593bd1737217c1f7ab0d4fd983fb834ec0ceb2c8a47ed4afe3e",
-        "contents_checksum": "04f1f05cc75156a6240a0e8d3e56bab4a6e1e73b80ba4449ad317f5361749a75",
+        "checksum": "9de67dcca25d9fe988f7bb50d51f469f15f94a18448baf324836e967ab33f00a",
+        "contents_checksum": "727cf52bb3893c60b77edd5989e9febe5445381d1a5ffeb4f9dbdbf3d1ca33ca",
         "size": 48204,
-        "source": "components/google-cloud-sdk-kubectl-20220722145557.tar.gz",
+        "source": "components/google-cloud-sdk-kubectl-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5109,7 +5013,7 @@
       "platform": {},
       "platform_required": true,
       "version": {
-        "build_number": 20220722145557,
+        "build_number": 20220826172526,
         "version_string": "1.22.12"
       }
     },
@@ -5744,15 +5648,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.5.3"
+        "version_string": "1.5.4"
       }
     },
     {
       "data": {
-        "checksum": "a6a9d97bbd8f47f60c931b4afa61e604d1dfd55bb82192ab32d9eb2d295b36b5",
-        "contents_checksum": "8306b904f95f187528c7d1a9357ca1122aebb87f738449edd3b4f608773c3ba2",
-        "size": 11400102,
-        "source": "components/google-cloud-sdk-local-extract-darwin-arm-20220527165258.tar.gz",
+        "checksum": "74e2a3c6fae41d212dc3350673812ee072217cef5f7c75c970bd0919c3c8827a",
+        "contents_checksum": "ca6077dc79a1ddbe0fc3a1f0efb44c176fe3f1f988c9f07a3c916bd157d99f82",
+        "size": 11628968,
+        "source": "components/google-cloud-sdk-local-extract-darwin-arm-20220819155753.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5776,16 +5680,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220527165258,
-        "version_string": "1.5.3"
+        "build_number": 20220819155753,
+        "version_string": "1.5.4"
       }
     },
     {
       "data": {
-        "checksum": "3744e613cd9c218a8ad0c713cea4c30c8bd4d34bddc2a4c1bff1208f8a6dcd2f",
-        "contents_checksum": "ae929c4c03575117c4c36d00fad3f9f417b54e03765091865ef2b449725dcc0c",
-        "size": 11814678,
-        "source": "components/google-cloud-sdk-local-extract-darwin-x86_64-20220527165258.tar.gz",
+        "checksum": "48d21d02fedd465b7e4c02a8e8eb5deefa747cca4b27495ff493eea987cd5650",
+        "contents_checksum": "b396466a8b76fbe681c7668a74f259d1c85b87dd1d16815607a6e71b7269c610",
+        "size": 12090208,
+        "source": "components/google-cloud-sdk-local-extract-darwin-x86_64-20220819155753.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5809,16 +5713,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220527165258,
-        "version_string": "1.5.3"
+        "build_number": 20220819155753,
+        "version_string": "1.5.4"
       }
     },
     {
       "data": {
-        "checksum": "86d0e6748dad80a1268b8e2835065e5982ebddc3a8048d55bbf301337a632e82",
-        "contents_checksum": "eff9cd2906e8c3b751b3c435e8ead1daf01aa68acb81f226a26da8404bc8fc6a",
-        "size": 11256244,
-        "source": "components/google-cloud-sdk-local-extract-linux-arm-20220527165258.tar.gz",
+        "checksum": "143af8b71ff10c26a6545334d83e1d400db8ba53b6795abafa51459254754758",
+        "contents_checksum": "0218d2321ec642b9c390bfd865b041a9dc823fc50eabb9fe6fff9275b4e8549b",
+        "size": 11498507,
+        "source": "components/google-cloud-sdk-local-extract-linux-arm-20220819155753.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5842,16 +5746,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220527165258,
-        "version_string": "1.5.3"
+        "build_number": 20220819155753,
+        "version_string": "1.5.4"
       }
     },
     {
       "data": {
-        "checksum": "c6ea29aebff7fc85fe5359111e7de402fb782e0a030676f978b897d335f1025b",
-        "contents_checksum": "b6cc9c0ff16c99643373b4c98f7956008fe31fe3a8762d2809848f372846a619",
-        "size": 13350856,
-        "source": "components/google-cloud-sdk-local-extract-linux-x86_64-20220527165258.tar.gz",
+        "checksum": "af0a9cf6453242db80c3e284e5dd7be5ae60693302e0d2b5e1dcf2f6a9f3b3b8",
+        "contents_checksum": "6361f67c833e6c20ce8c09af3f7004746edb5fd2be9c72c65b150245d386cfa5",
+        "size": 13663568,
+        "source": "components/google-cloud-sdk-local-extract-linux-x86_64-20220819155753.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -5875,8 +5779,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220527165258,
-        "version_string": "1.5.3"
+        "build_number": 20220819155753,
+        "version_string": "1.5.4"
       }
     },
     {
@@ -6102,15 +6006,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.12.1-rc.3"
+        "version_string": "1.12.2-rc.2"
       }
     },
     {
       "data": {
-        "checksum": "94b193a4a7acffd284c5feb704cc32ae452bb67cf98f70cd856d05f7e7f358bf",
-        "contents_checksum": "0d7d9a897459caf53567691cf1d746a6e43501afa673bea83d4112af919527ff",
-        "size": 25577150,
-        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20220722145557.tar.gz",
+        "checksum": "3d68d8a604dcf4123f7e52b839ab67909956cbee8bef9f592ae31173a0c77e59",
+        "contents_checksum": "72b328cc2cd63d282976b31e57b9391789a45e629d114c5bfa701fb1b20bc6df",
+        "size": 25577195,
+        "source": "components/google-cloud-sdk-nomos-darwin-x86_64-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6134,16 +6038,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220722145557,
-        "version_string": "1.12.1-rc.3"
+        "build_number": 20220826172526,
+        "version_string": "1.12.2-rc.2"
       }
     },
     {
       "data": {
-        "checksum": "e5195285ab44143b5953b2364d91ab09e1390780a27879b463e3956069867fc9",
-        "contents_checksum": "deef246aecb75a2157c43d2211be9c60732ffccacc0c0848a2bb521f665521af",
-        "size": 26179386,
-        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20220722145557.tar.gz",
+        "checksum": "6ffb0aaa5b7d76ce29a8460da26014eef438d077bfecf440198df041c17cedfe",
+        "contents_checksum": "bb0711b94470949df670ebedd6dccad98334276aab1547750be9b73ba31f9079",
+        "size": 26179434,
+        "source": "components/google-cloud-sdk-nomos-linux-x86_64-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6167,8 +6071,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220722145557,
-        "version_string": "1.12.1-rc.3"
+        "build_number": 20220826172526,
+        "version_string": "1.12.2-rc.2"
       }
     },
     {
@@ -6198,15 +6102,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.2.0"
+        "version_string": "0.3.0"
       }
     },
     {
       "data": {
-        "checksum": "9f29cc600b38245897cbcc5e3bb8d2e9519fcb7e534b476d9eb5543bab6b4ee3",
-        "contents_checksum": "88bcd25ebaece120c436e76e59bc7036d03b16269056b5f5303bd590cfbb8ec4",
-        "size": 834432,
-        "source": "components/google-cloud-sdk-package-go-module-darwin-x86_64-20220624143124.tar.gz",
+        "checksum": "3e42f27fb89439fc841e2081b0f95e39ccee4ab40a50310d6b878fc90d136c68",
+        "contents_checksum": "425ac490a55f1a497eb48990542b2dd80f1f9476e129da7470f658483af4b30b",
+        "size": 840902,
+        "source": "components/google-cloud-sdk-package-go-module-darwin-x86_64-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6230,16 +6134,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220624143124,
-        "version_string": "0.2.0"
+        "build_number": 20220826172526,
+        "version_string": "0.3.0"
       }
     },
     {
       "data": {
-        "checksum": "b76e2ad34599a5ca779dcfde906b98ce54f84b48fb9e8341b8a0a366fe141646",
-        "contents_checksum": "f6bb7e482d6a1cd2cc8ac541a7a7d3c447ba1e35f158e98f6dc5855dd7178ccf",
-        "size": 835647,
-        "source": "components/google-cloud-sdk-package-go-module-linux-x86_64-20220624143124.tar.gz",
+        "checksum": "7ea38fa933af77df34b47611bea069f00747a285aa25f64302b1fb5b7aa78598",
+        "contents_checksum": "89890af46a25dcb37c9ab6e7d3a90f182b252565bbf0d55e6663e3f1539bf175",
+        "size": 842011,
+        "source": "components/google-cloud-sdk-package-go-module-linux-x86_64-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6263,16 +6167,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220624143124,
-        "version_string": "0.2.0"
+        "build_number": 20220826172526,
+        "version_string": "0.3.0"
       }
     },
     {
       "data": {
-        "checksum": "b523eb4afbe2332941a5c983ababf1719b18137c479c27fb316b53774d12ddd3",
-        "contents_checksum": "1e9e5b4c5711a741356616939b9d82029668ba91bf14a3446d29012dce805d84",
-        "size": 841003,
-        "source": "components/google-cloud-sdk-package-go-module-windows-x86_64-20220624143124.tar.gz",
+        "checksum": "98898c89fa374db2b42d5833605f49dc4701ee352720d5f2971900e50d551173",
+        "contents_checksum": "7eb95df0b6f53db8843a772d27259b2e6e5e0ead95ca9c8ba18f6bc1041b61c9",
+        "size": 847290,
+        "source": "components/google-cloud-sdk-package-go-module-windows-x86_64-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6296,8 +6200,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220624143124,
-        "version_string": "0.2.0"
+        "build_number": 20220826172526,
+        "version_string": "0.3.0"
       }
     },
     {
@@ -6434,15 +6338,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "1.39.1"
+        "version_string": "1.39.2"
       }
     },
     {
       "data": {
-        "checksum": "c83173b24bdb4f78e7950a1593f73c49eec5dfc6ccdb332212e7932bed832245",
-        "contents_checksum": "6a4be275b2f87e0b703db49a582ae26cbd19e2fdaebb57220d826a7df00f4ad9",
-        "size": 20226684,
-        "source": "components/google-cloud-sdk-skaffold-darwin-arm-20220708145531.tar.gz",
+        "checksum": "e899765e4380599af9bd4894d48896290b615fa8a1445bd5d16d5a3f1bcd0fad",
+        "contents_checksum": "22a0fb78e2d5eefec2c4850e82412c4778510f1234e1d7d3fa87cf03670cfb38",
+        "size": 20226817,
+        "source": "components/google-cloud-sdk-skaffold-darwin-arm-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6467,16 +6371,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220708145531,
-        "version_string": "1.39.1"
+        "build_number": 20220826172526,
+        "version_string": "1.39.2"
       }
     },
     {
       "data": {
-        "checksum": "fcc5c4cd1f287eb246ee8249bff3c48e4ff4c716e7082674905a644abd4d15d1",
-        "contents_checksum": "704148fa5cf9538397a9e502f9d6ff384e1e2b0ac998da8ff41baa521947c609",
-        "size": 21900843,
-        "source": "components/google-cloud-sdk-skaffold-darwin-x86_64-20220708145531.tar.gz",
+        "checksum": "14f3f51835a36a0db6abe71517c81bda944abe5427b16dcaf2deae41ffe2aa10",
+        "contents_checksum": "61f35dce02f4aa7185a840edc6e46ddb890c222a3724ad5dbda8c69bcd6ef64d",
+        "size": 21901265,
+        "source": "components/google-cloud-sdk-skaffold-darwin-x86_64-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6501,16 +6405,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220708145531,
-        "version_string": "1.39.1"
+        "build_number": 20220826172526,
+        "version_string": "1.39.2"
       }
     },
     {
       "data": {
-        "checksum": "f56936cce7576225d286db11fe085ae47ca6676d462306319d30b079a04f7909",
-        "contents_checksum": "90b59d90dc9af7c243e75a678bd5b7e4a2a79e3102ccf4316c57a817d0d3fcbe",
-        "size": 18444524,
-        "source": "components/google-cloud-sdk-skaffold-linux-arm-20220708145531.tar.gz",
+        "checksum": "d17c942661610cfefeb70246367e47dda3d53cfa159f3cdeee88291f96ee8743",
+        "contents_checksum": "0ec70a45c6531cdecd80d4bf27964ba2bb8b28727fc969ae449c0605c977a474",
+        "size": 18444703,
+        "source": "components/google-cloud-sdk-skaffold-linux-arm-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6535,16 +6439,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220708145531,
-        "version_string": "1.39.1"
+        "build_number": 20220826172526,
+        "version_string": "1.39.2"
       }
     },
     {
       "data": {
-        "checksum": "0e59595854af5e6155764988534936671ec904fe512b3acaefa5616c199b27bb",
-        "contents_checksum": "4d48dbb52dc3b968043cdd39743fbf11e25e67c51cc972a147aafa49d284820e",
-        "size": 20095248,
-        "source": "components/google-cloud-sdk-skaffold-linux-x86_64-20220708145531.tar.gz",
+        "checksum": "03e77aab6192daf99ea8e4287784e26f38c7a9a53f94a47423b0c620914164ff",
+        "contents_checksum": "11a59052b307e9158369965a3906d011746054ec3e51003d424139a9d859f17f",
+        "size": 20095599,
+        "source": "components/google-cloud-sdk-skaffold-linux-x86_64-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6569,16 +6473,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220708145531,
-        "version_string": "1.39.1"
+        "build_number": 20220826172526,
+        "version_string": "1.39.2"
       }
     },
     {
       "data": {
-        "checksum": "88d815602c3edbc552bc31fbef5c9808b6a500ecef5d17dc094b9cb746c46ee5",
-        "contents_checksum": "956bc2c21a1bc72e0f34e83ed952e57aed02409025a706fc9762e85b11e6c736",
-        "size": 20272472,
-        "source": "components/google-cloud-sdk-skaffold-windows-x86_64-20220708145531.tar.gz",
+        "checksum": "9957ced81a76ae854518fc57bbc0b63296d8d24dc397fbcca9d75cf4bc389233",
+        "contents_checksum": "78a03581dc7cfa2e21db9c7d965d4ade8227d47746b9893c43b341ab4658cce1",
+        "size": 20272661,
+        "source": "components/google-cloud-sdk-skaffold-windows-x86_64-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6603,8 +6507,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220708145531,
-        "version_string": "1.39.1"
+        "build_number": 20220826172526,
+        "version_string": "1.39.2"
       }
     },
     {
@@ -6690,15 +6594,15 @@
       "platform_required": false,
       "version": {
         "build_number": 0,
-        "version_string": "0.6.2"
+        "version_string": "0.7.0"
       }
     },
     {
       "data": {
-        "checksum": "2db0f4ccc632952976a8c675915d04e388e5288f1bded0004aa0b4548e5e2f2c",
-        "contents_checksum": "2bf5561e40bf578793db54c3bbd1ab3cccb1a530867b0dcd01fa8006f902e440",
-        "size": 52257884,
-        "source": "components/google-cloud-sdk-terraform-tools-darwin-arm-20220805142045.tar.gz",
+        "checksum": "df4969bf88bcde124ccf58e3ea4f6c2856c3628a531e6873715dde4be033eed4",
+        "contents_checksum": "9e328cb6ada661dfb677c6e0568ae2298f0e59f21abbc63af33c30f569173245",
+        "size": 53471027,
+        "source": "components/google-cloud-sdk-terraform-tools-darwin-arm-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6722,16 +6626,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
-        "version_string": "0.6.2"
+        "build_number": 20220826172526,
+        "version_string": "0.7.0"
       }
     },
     {
       "data": {
-        "checksum": "ff940b3f7f91e63644da8a8fda134fe13ae65ed9f7f286382005ef762c55eb8d",
-        "contents_checksum": "e9d997f7dda1a5c7dd0de150573872d096e9ec807106205bd95b95b754ac19ee",
-        "size": 54400276,
-        "source": "components/google-cloud-sdk-terraform-tools-darwin-x86_64-20220805142045.tar.gz",
+        "checksum": "086f3d5c07cd656955422e74991555cc05e275d6e28f05f653ce16eeea81efd9",
+        "contents_checksum": "b4602929326859a98701b70ee6c9ba7d71b3af98fbdf02a881e1e983c1d377dd",
+        "size": 55622301,
+        "source": "components/google-cloud-sdk-terraform-tools-darwin-x86_64-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6755,8 +6659,8 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
-        "version_string": "0.6.2"
+        "build_number": 20220826172526,
+        "version_string": "0.7.0"
       }
     },
     {
@@ -6794,10 +6698,10 @@
     },
     {
       "data": {
-        "checksum": "c068789f390d63b85fa827c1925b873d7915668afc3f9d1a8206c6b6b033be4d",
-        "contents_checksum": "4ee8d2c3524ed33a1b182632737bdce9c4bb4388f3687dd9efb73e26ad088ed0",
-        "size": 54026742,
-        "source": "components/google-cloud-sdk-terraform-tools-linux-x86_64-20220805142045.tar.gz",
+        "checksum": "c78defd4007e3b3a1a87a5779b39d71145f6fc8fa86de5eec158caa28bb2607a",
+        "contents_checksum": "4298021866825f156ea46eb5db6dda3a2046fb3553c68a1813fd430e1126b4fc",
+        "size": 55278996,
+        "source": "components/google-cloud-sdk-terraform-tools-linux-x86_64-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6821,16 +6725,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
-        "version_string": "0.6.2"
+        "build_number": 20220826172526,
+        "version_string": "0.7.0"
       }
     },
     {
       "data": {
-        "checksum": "c0a861db3267e3031484f56cb57a79b788e8c6dd1ae54e7ae641ae57199c5f0a",
-        "contents_checksum": "347ce25567f86f1b4c1ddea26309960f5f16fe6b4880881f11805a5502e1c615",
-        "size": 54067583,
-        "source": "components/google-cloud-sdk-terraform-tools-windows-x86_64-20220805142045.tar.gz",
+        "checksum": "49f3e027472ae1ce14955e7a03847900a5fa25a75ec6dac9728aefa17441b0ef",
+        "contents_checksum": "986d2f4894422b26c9932507e91c656b7f264c55a544f7c1656e9a4a75ef4bd8",
+        "size": 55295288,
+        "source": "components/google-cloud-sdk-terraform-tools-windows-x86_64-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6854,16 +6758,16 @@
       },
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
-        "version_string": "0.6.2"
+        "build_number": 20220826172526,
+        "version_string": "0.7.0"
       }
     },
     {
       "data": {
-        "checksum": "976b46cc3e4533ddaa6f9f08960a33e49298ef59a362ad0acf6e7bd4998dc2e6",
-        "contents_checksum": "655fcf038c69bc6f661d32b9a7c59b6eb5e5a76259924dfbf127aac56311dde2",
-        "size": 36186213,
-        "source": "components/google-cloud-sdk-tests-20220805142045.tar.gz",
+        "checksum": "a070114060f948bdfd1ed7f1947098b042aa260d5123f0d60fa0e145795619c9",
+        "contents_checksum": "2089133ad95150f0c960621fbd43ce19e12550bf9fc1e83af6f53e08ba99807b",
+        "size": 36344281,
+        "source": "components/google-cloud-sdk-tests-20220826172526.tar.gz",
         "type": "tar"
       },
       "dependencies": [
@@ -6880,8 +6784,8 @@
       "platform": {},
       "platform_required": false,
       "version": {
-        "build_number": 20220805142045,
-        "version_string": "2022.08.05"
+        "build_number": 20220826172526,
+        "version_string": "2022.08.26"
       }
     }
   ],
@@ -6900,11 +6804,11 @@
   ],
   "post_processing_command": "components post-process",
   "release_notes_url": "RELEASE_NOTES",
-  "revision": 20220805142045,
+  "revision": 20220826172526,
   "schema_version": {
     "no_update": false,
     "url": "https://dl.google.com/dl/cloudsdk/channels/rapid/google-cloud-sdk.tar.gz",
     "version": 3
   },
-  "version": "397.0.0"
-}
\ No newline at end of file
+  "version": "400.0.0"
+}
diff --git a/pkgs/tools/admin/google-cloud-sdk/data.nix b/pkgs/tools/admin/google-cloud-sdk/data.nix
index f4992b63d5d5..5c634ff61e01 100644
--- a/pkgs/tools/admin/google-cloud-sdk/data.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/data.nix
@@ -1,32 +1,32 @@
 # DO NOT EDIT! This file is generated automatically by update.sh
 { }:
 {
-  version = "397.0.0";
+  version = "400.0.0";
   googleCloudSdkPkgs = {
     x86_64-linux =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-397.0.0-linux-x86_64.tar.gz";
-        sha256 = "1b7ggqc43xyszb583paky4gvph4ncvvwpdy1037dj1ckrd53bg00";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-400.0.0-linux-x86_64.tar.gz";
+        sha256 = "0i9xvg26d4rl3nas49rmxbmbwq127nwvgp0di7rszddj63wj7py9";
       };
     x86_64-darwin =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-397.0.0-darwin-x86_64.tar.gz";
-        sha256 = "0iiyga7b4axkprif5gyqnr8sjkv9nap5lvabgfx5845br7hzr5ps";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-400.0.0-darwin-x86_64.tar.gz";
+        sha256 = "0ajywp16105yhxs5hv4cz7vg3jr9wqggb0fcimb23qpvn3xqh6xw";
       };
     aarch64-linux =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-397.0.0-linux-arm.tar.gz";
-        sha256 = "102vw2f2q28c54hvn4hlp2da3zsib16z6hkz41079c1pmiybysi1";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-400.0.0-linux-arm.tar.gz";
+        sha256 = "0dpl7cd1z05q0mgp5qxn23jjsvjhbfxhpjbd4pmhl62qp8x4m5mm";
       };
     aarch64-darwin =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-397.0.0-darwin-arm.tar.gz";
-        sha256 = "0hp60fpmsvhn046sp0wb52xszkmin5v235khbxb82wr0vsgnqd7z";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-400.0.0-darwin-arm.tar.gz";
+        sha256 = "16lxw3vrydzn36zwvl74akfgxx6m7mrjfd3dc8kvl1wvbbdqqz3j";
       };
     i686-linux =
       {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-397.0.0-linux-x86.tar.gz";
-        sha256 = "1xw4jzl85didin26q9sg7j1pip4bmap5d0ac9ywbj0vni71mqx26";
+        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-400.0.0-linux-x86.tar.gz";
+        sha256 = "09mn21ii17h8rfcmkwgmm3wpkiykgw9kc1dxjpaazxvxbmx0bi2y";
       };
   };
 }
diff --git a/pkgs/tools/admin/google-cloud-sdk/update.sh b/pkgs/tools/admin/google-cloud-sdk/update.sh
index 2630df9bcec1..ce19ef1a6e30 100755
--- a/pkgs/tools/admin/google-cloud-sdk/update.sh
+++ b/pkgs/tools/admin/google-cloud-sdk/update.sh
@@ -6,7 +6,7 @@ BASE_URL="$CHANNEL_URL/downloads/google-cloud-sdk"
 
 # Version of Google Cloud SDK from
 # https://cloud.google.com/sdk/docs/release-notes
-VERSION="397.0.0"
+VERSION="400.0.0"
 
 function genMainSrc() {
     local url="${BASE_URL}-${VERSION}-${1}-${2}.tar.gz"
@@ -47,4 +47,4 @@ EOF
 
 } >data.nix
 
-curl "${CHANNEL_URL}/components-v${VERSION}.json" > components.json
+curl "${CHANNEL_URL}/components-v${VERSION}.json" -w "\n" > components.json
