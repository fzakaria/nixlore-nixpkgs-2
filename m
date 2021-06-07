From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: remove setting of CMAKE_CXX_STANDARD flag
Date: Mon, 07 Jun 2021 18:31:40 +0000
Message-ID: <126105.c856166224@nixpkgs.nixlore.dev>
In-Reply-To: <126105@nixpkgs.nixlore.dev>
References: <126105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126105#issuecomment-856166224
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126105` at 83cb2567 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- linuxPackages_hardkernel_4_14.sysdig
- linuxPackages_hardkernel_latest.sysdig

  125 packages failed to build:

- beancount <https://gist.github.com/d5624d612a8306271be432aae958c46a> (python38Packages.beancount)
- charge-lnd <https://gist.github.com/ae136dda6c0e5b07e39988b82e3d7286>
- deja-dup <https://gist.github.com/441068f078ed13a2d9947c4af8391167>
- duplicity <https://gist.github.com/76df2f6843e43dd41fd8dbe6b134c407>
- duply <https://gist.github.com/dc0f0f6959372189a9dd31c598821972>
- dvc-with-remotes <https://gist.github.com/3105b1736f8b2971f8d037739c509459>
- fava <https://gist.github.com/46fad234904850fd131cb3433879c476>
- fcitx5-mozc <https://gist.github.com/bda0da9a58ee4e103aa845f817ba274b>
- gcalcli <https://gist.github.com/819a77d8b645c1cfb9650c2fdd48ea25>
- git-annex-remote-googledrive <https://gist.github.com/978f2ecfba6dab89b4d0f06aa11a1632>
- grpc <https://gist.github.com/3f8bd50935b37afe8c26ab51a7cb252d>
- ledger2beancount <https://gist.github.com/31a9bade5e3f739b27a11e76e63001ae>
- lieer <https://gist.github.com/0f7dba0b11dc1a3e935432dd2fb433b4>
- lndmanage <https://gist.github.com/18d937ad3108470c855c0b8ee60f7371>
- murmur <https://gist.github.com/9c186dda3983441ba4f631c25cd93edf>
- python38Packages.beancount_docverif <https://gist.github.com/ba01df15392b78e430fcf2c439667f3d>
- python38Packages.chirpstack-api <https://gist.github.com/1d2216357fa6d59451a4668b298f6e0b>
- python38Packages.cirq <https://gist.github.com/04b22bf9ff690bb489e0cc3f91bee43c>
- python38Packages.cirq-google <https://gist.github.com/b28f755764eaf563e9c505901ff9272b>
- python38Packages.drivelib <https://gist.github.com/2a165a14b72b7fda56fbd6060740b3a4>
- python38Packages.goobook <https://gist.github.com/8b56224a90df72410a76dba7a3347119>
- python38Packages.google-api-core <https://gist.github.com/faf63e22301345f5dd263fb0d587d2dc>
- python38Packages.google-api-python-client <https://gist.github.com/2ef7c964a93a25cf838dad627e3e2d5b>
- python38Packages.google-cloud-access-context-manager <https://gist.github.com/670d1618216e3093b5475e8486401b66>
- python38Packages.google-cloud-asset <https://gist.github.com/b7c9647765879a23769c1d507aeb990f>
- python38Packages.google-cloud-automl <https://gist.github.com/c3b8e5c95f94ce7b7e7cf1e796f827e1>
- python38Packages.google-cloud-bigquery <https://gist.github.com/518404d460535c55b562395a3d410466>
- python38Packages.google-cloud-bigquery-datatransfer <https://gist.github.com/af8bf4977d2e127fa66b1291cdb8b0ad>
- python38Packages.google-cloud-bigtable <https://gist.github.com/921e334cdfb5a530b536f9534a8539cd>
- python38Packages.google-cloud-container <https://gist.github.com/b788ae18c4005e2db569179fa9d2af88>
- python38Packages.google-cloud-core <https://gist.github.com/ee1003203afea6ab085af867c9506ff5>
- python38Packages.google-cloud-dataproc <https://gist.github.com/3ca1b466e8a470f017101d59979fff1d>
- python38Packages.google-cloud-datastore <https://gist.github.com/b8323d0ee254e8763066f3da89e7a3c2>
- python38Packages.google-cloud-dlp <https://gist.github.com/4e7585dc70e380fa5a77f6f57ee0c1c7>
- python38Packages.google-cloud-dns <https://gist.github.com/1699b422ba5eb267e65ba82f754fde96>
- python38Packages.google-cloud-error-reporting <https://gist.github.com/da37381b6094df538a1725687ebd9ce6>
- python38Packages.google-cloud-firestore <https://gist.github.com/567a566cd25a17d4f645b4d1d253183f>
- python38Packages.google-cloud-iam <https://gist.github.com/b85ab6244f2d6be99fe2a0c7508e115a>
- python38Packages.google-cloud-iot <https://gist.github.com/b34f07a4b589378ccf38cc10259a417e>
- python38Packages.google-cloud-kms <https://gist.github.com/6113317180bc4a831a3bf9df9982020b>
- python38Packages.google-cloud-language <https://gist.github.com/b890325be956dd0e2d3a5046f73b6322>
- python38Packages.google-cloud-logging <https://gist.github.com/5356f6e5700cc5e3fb0336c7207d9481>
- python38Packages.google-cloud-monitoring <https://gist.github.com/e398498ef1f3eac6ce7f6511298ac60f>
- python38Packages.google-cloud-org-policy <https://gist.github.com/385c37182ecf0a1a473897993ba26f3e>
- python38Packages.google-cloud-os-config <https://gist.github.com/35f285dfa4998acf545819e40b52702b>
- python38Packages.google-cloud-pubsub <https://gist.github.com/dfe1193daea66c5dead0681e00d17989>
- python38Packages.google-cloud-redis <https://gist.github.com/fcadb074d461c077bec02a5dba07001b>
- python38Packages.google-cloud-resource-manager <https://gist.github.com/0df4a8a9bd1101fa402a798fbefdc4f7>
- python38Packages.google-cloud-runtimeconfig <https://gist.github.com/d4a0ca6307f7c60bea2abeaa08a944db>
- python38Packages.google-cloud-secret-manager <https://gist.github.com/818e389b08be375992a86c6b7be6e484>
- python38Packages.google-cloud-securitycenter <https://gist.github.com/9c9e725f5a69afd859ce069c14b92755>
- python38Packages.google-cloud-spanner <https://gist.github.com/3e27bd827a14712c918546257cdbaa7a>
- python38Packages.google-cloud-speech <https://gist.github.com/aec9b1ce61fa181d7da2c26a75e9972d>
- python38Packages.google-cloud-storage <https://gist.github.com/40c95d492019d1cc464f43979d6836b9>
- python38Packages.google-cloud-tasks <https://gist.github.com/9042300b01fc8e54ccb7013abd9a84b7>
- python38Packages.google-cloud-texttospeech <https://gist.github.com/6ff3916527f1c1732cf0182687f3e0ca>
- python38Packages.google-cloud-trace <https://gist.github.com/48a7cbb7a302d1ac02fb0f0d49270e78>
- python38Packages.google-cloud-translate <https://gist.github.com/c050f11e7c71e1f289a3a60366aefa68>
- python38Packages.google-cloud-videointelligence <https://gist.github.com/ec71d8eeae9a6e437bac2a7a7ae5e9d1>
- python38Packages.google-cloud-vision <https://gist.github.com/44eb8a95644ecbfec80622e3c3aa15b0>
- python38Packages.google-cloud-websecurityscanner <https://gist.github.com/fd542a4bacb0bf0575f92eead27fe092>
- python38Packages.googleapis-common-protos <https://gist.github.com/49d0a5a898e43644644789e91d6eee5b>
- python38Packages.grpc_google_iam_v1 <https://gist.github.com/1dcff8e78530f638331aa5d752ff90eb>
- python38Packages.oauthenticator <https://gist.github.com/b93dc2737ff485026fc0b80720c62e8d>
- python38Packages.pathy <https://gist.github.com/4848743a7f2b0fbadd08f5b5112141f0>
- python38Packages.proto-plus <https://gist.github.com/4c08e573fdd4fcf3f0a14f4c63b5a316>
- python38Packages.pydrive <https://gist.github.com/9009a6ed8e58ea53e34515760297e70e>
- python38Packages.spacy <https://gist.github.com/cb63a93185d03c7c53ac745ec74a21ae>
- python38Packages.textacy <https://gist.github.com/f3481c675ee5cb6810ba113f4ea95b2b>
- python38Packages.weboob <https://gist.github.com/10837f831db7c41918c22c6729d37bed>
- python38Packages.woob <https://gist.github.com/60fa0abbbbf1e6ec0aba56cca936f84e>
- python39Packages.beancount <https://gist.github.com/dd3eb9927ccefdff6a47e5941d03f431>
- python39Packages.beancount_docverif <https://gist.github.com/6e919cfc68f47cc2bbb2e9f7c45b6b34>
- python39Packages.chirpstack-api <https://gist.github.com/34826dbbe9de7e8bb74cc91929423f6f>
- python39Packages.cirq-google <https://gist.github.com/fd4aeac69635681d3e0746927f875c9b>
- python39Packages.drivelib <https://gist.github.com/839975b63954d12ea7a6094247561e72>
- python39Packages.goobook <https://gist.github.com/b16af07221b49187eecca6308c09eae4>
- python39Packages.google-api-core <https://gist.github.com/842a33b3df4edd91e07b0362010b6d59>
- python39Packages.google-api-python-client <https://gist.github.com/f0cbf3b80871de3882df64c536051d16>
- python39Packages.google-cloud-access-context-manager <https://gist.github.com/5a729f95e93517896f6c5588806c339e>
- python39Packages.google-cloud-asset <https://gist.github.com/638914ac9ce8002a0b413fc68c0f464d>
- python39Packages.google-cloud-automl <https://gist.github.com/a70be7089ad21dce9b81faa0e313ea17>
- python39Packages.google-cloud-bigquery <https://gist.github.com/f4d949d4d8bb3296c9e2261535a64a57>
- python39Packages.google-cloud-bigquery-datatransfer <https://gist.github.com/3fe554fc4618e7278f8dc0f0ccab7f70>
- python39Packages.google-cloud-bigtable <https://gist.github.com/60eb9dcf4bfaf57cea1b0570b6aad35f>
- python39Packages.google-cloud-container <https://gist.github.com/bd080edabea98e468f39b2b9a34acca7>
- python39Packages.google-cloud-core <https://gist.github.com/0ef6f05626be281ef324ff0555e634a2>
- python39Packages.google-cloud-dataproc <https://gist.github.com/6f6dedab883f2a193c1aa00f4ae5a1e2>
- python39Packages.google-cloud-datastore <https://gist.github.com/4b833ea4728f371f443c4b140aeaa86c>
- python39Packages.google-cloud-dlp <https://gist.github.com/a58a94da34405bfdb00ffe708454bfcd>
- python39Packages.google-cloud-dns <https://gist.github.com/2f51a830e1bca106dcfed361131f6feb>
- python39Packages.google-cloud-error-reporting <https://gist.github.com/afc9cb0440296edec92530c47bf6896f>
- python39Packages.google-cloud-firestore <https://gist.github.com/dc8c14ef5be20767f55ff9ef5706f04b>
- python39Packages.google-cloud-iam <https://gist.github.com/62dc19eb5f5373785301ad431e9382a1>
- python39Packages.google-cloud-iot <https://gist.github.com/1b65af66829b93de71e61d11f1c1fae6>
- python39Packages.google-cloud-kms <https://gist.github.com/4e59924eab0ea626004a00e8a105d191>
- python39Packages.google-cloud-language <https://gist.github.com/ec145aadaeeb08214cf652653b128e32>
- python39Packages.google-cloud-logging <https://gist.github.com/4495119350ff7b76821ce2d21ff3a222>
- python39Packages.google-cloud-monitoring <https://gist.github.com/c96fd27b75dec3ae82f1fca50d68370b>
- python39Packages.google-cloud-org-policy <https://gist.github.com/255bcac1f730e1bde66e9dc38ec2091e>
- python39Packages.google-cloud-os-config <https://gist.github.com/8b3c21ba84fe442ae38bdf3ef8eefb83>
- python39Packages.google-cloud-pubsub <https://gist.github.com/9ca1483a743f4640b9dbd246a1b5a8b8>
- python39Packages.google-cloud-redis <https://gist.github.com/e53f8659aac610918c6044006d877f28>
- python39Packages.google-cloud-resource-manager <https://gist.github.com/f1234cd4c31010eb163bbeeb9044e03d>
- python39Packages.google-cloud-runtimeconfig <https://gist.github.com/91fdc1c1bfe0bb3f974da026c9b90f1a>
- python39Packages.google-cloud-secret-manager <https://gist.github.com/96d41cfc0593d2bd1a659158bc6cf63d>
- python39Packages.google-cloud-securitycenter <https://gist.github.com/7a8ce26ba01f9d3de0633b0eb6167ecb>
- python39Packages.google-cloud-spanner <https://gist.github.com/c1b044afb8531ffd5cb85d0f661fd3a5>
- python39Packages.google-cloud-speech <https://gist.github.com/58d85ca0cba734b1c8651581814dfff8>
- python39Packages.google-cloud-storage <https://gist.github.com/76aa7cf750943cf8f855cd9578b4feba>
- python39Packages.google-cloud-tasks <https://gist.github.com/7a3f5ee9e4a10ea0fe6e29dd5a6c54f8>
- python39Packages.google-cloud-texttospeech <https://gist.github.com/64a805088456a2f8769bf6b41c901369>
- python39Packages.google-cloud-trace <https://gist.github.com/8d93ac2660fa74ed25716b6f569ac30a>
- python39Packages.google-cloud-translate <https://gist.github.com/573441b8f7240db32807a7710ab3649c>
- python39Packages.google-cloud-videointelligence <https://gist.github.com/d21a6f8647d0264870c7687ecc868c4a>
- python39Packages.google-cloud-vision <https://gist.github.com/8f37b745a5a07ac24690162bb916b0db>
- python39Packages.google-cloud-websecurityscanner <https://gist.github.com/bf9967b1e862a9cedcbb0efc6e6270ba>
- python39Packages.googleapis-common-protos <https://gist.github.com/8bc589de76193cdd1724a821495d0ce1>
- python39Packages.grpc_google_iam_v1 <https://gist.github.com/172a881962ed41d812718f8e2cc9adf3>
- python39Packages.oauthenticator <https://gist.github.com/1dc6243ebfc540df1d79dca63e9e5fc3>
- python39Packages.proto-plus <https://gist.github.com/9d125811ce25134d17836e68d60fe836>
- python39Packages.pydrive <https://gist.github.com/d2448bf0c3ee5c1e8aa594967360be34>
- python39Packages.weboob <https://gist.github.com/72850b4fc7fd205f15b7637ac04a3175>
- python39Packages.woob <https://gist.github.com/d3e6d938d6911c2b0312205898c165a4>
- wal_e <https://gist.github.com/e69a169c9a3f29bb190387500e4ed10c>

  57 packages skipped due to time constraints:

- bear
- google-cloud-cpp
- gpt2tc
- home-assistant
- kmymoney
- linuxPackages-libre.sysdig
- linuxPackages.sysdig (linuxPackages_5_10.sysdig)
- linuxPackages_4_14.sysdig
- linuxPackages_4_19.sysdig
- linuxPackages_4_4.sysdig
- ...

  1 package built successfully:

- abseil-cpp

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126105` at 83cb2567 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.tensorflowWithCuda
- python38Packages.textacy
- python39Packages.tensorflowWithCuda

  124 packages failed to build:

- beancount <https://gist.github.com/6e265e791c93ff7da049b7a38006afbd> (python38Packages.beancount)
- bear <https://gist.github.com/191a8e12906efd03aecd151803d47295>
- charge-lnd <https://gist.github.com/fd0d0c69a30343cc78659de04404335e>
- deja-dup <https://gist.github.com/770026236ade2c8283ae5bdc608fee24>
- duplicity <https://gist.github.com/a686c0887efb4420d01117d30dd29b7b>
- duply <https://gist.github.com/f08859962fcb4c9b62bc8efd242c2eed>
- dvc-with-remotes <https://gist.github.com/f6bab62834429d3145fdb58ce4aa7fff>
- fava <https://gist.github.com/5c444aa3828ee541cc490f8e2717a134>
- fcitx5-mozc <https://gist.github.com/ed370fb4ff91e4ecf96a97c0ce78587d>
- gcalcli <https://gist.github.com/9574aa6ade0d58c1d61dd17adc79609e>
- git-annex-remote-googledrive <https://gist.github.com/7030fe8aba328b36df6b05ff1869622d>
- grpc <https://gist.github.com/b837e61815574dab544dc0535bedeb99>
- ledger2beancount <https://gist.github.com/cbb90dd8eb6021ef67864940d86691f7>
- lieer <https://gist.github.com/a339a8a50c9e250ffa7ac759a3036f01>
- lndmanage <https://gist.github.com/2d140c95c67363d6bb0f176fb101ffa9>
- murmur <https://gist.github.com/47166b05567b9d53084b4d4d2f6b1cf0>
- python38Packages.beancount_docverif <https://gist.github.com/ad7ab30d8d49766b1c26550a9d0aed5d>
- python38Packages.chirpstack-api <https://gist.github.com/9719c8400c2ef74599cbc635a86980ec>
- python38Packages.cirq <https://gist.github.com/31e52f7005c498956676913196d6203f>
- python38Packages.cirq-google <https://gist.github.com/7fb4e7ddb4b8aa9e6a1ee35617cfc3e0>
- python38Packages.drivelib <https://gist.github.com/c4500be34adda022b9c8d02b82913eb2>
- python38Packages.goobook <https://gist.github.com/a541b2b79b749f677349fcc34e1758aa>
- python38Packages.google-api-core <https://gist.github.com/4eec3097e75189332271148dab188905>
- python38Packages.google-api-python-client <https://gist.github.com/f128ae835d381dfeac5e0df4968cc8ec>
- python38Packages.google-cloud-access-context-manager <https://gist.github.com/84414cd24ff62b9ab9080e88c8532355>
- python38Packages.google-cloud-asset <https://gist.github.com/e2ec82e11dd8f17e4779af1eecc55dba>
- python38Packages.google-cloud-automl <https://gist.github.com/080a7916296c882646318df1c50bab24>
- python38Packages.google-cloud-bigquery <https://gist.github.com/068e431305c7a0e9257fad307a0f28fe>
- python38Packages.google-cloud-bigquery-datatransfer <https://gist.github.com/64fbe209b79a4338be40b35ca81663b1>
- python38Packages.google-cloud-bigtable <https://gist.github.com/ee8f8a4f553053d3946b06e8b06ec3b6>
- python38Packages.google-cloud-container <https://gist.github.com/4b1dcae8d6cea4266a9e2faeadac0c24>
- python38Packages.google-cloud-core <https://gist.github.com/ed634d65084098f912c9ac20280c615f>
- python38Packages.google-cloud-dataproc <https://gist.github.com/d83fff43766c2c84bf6f2554915490a9>
- python38Packages.google-cloud-datastore <https://gist.github.com/7c578df25a27bfbe7c8249d4d28179e4>
- python38Packages.google-cloud-dlp <https://gist.github.com/9d8fce72ce67ef3036069bd0383e3fc0>
- python38Packages.google-cloud-dns <https://gist.github.com/e65d0232ea34dfdb369be83bca13203d>
- python38Packages.google-cloud-error-reporting <https://gist.github.com/4c78060c28a1cec4a2c05469c6c2d085>
- python38Packages.google-cloud-firestore <https://gist.github.com/874178968eb7ff23d534bf61d1df1681>
- python38Packages.google-cloud-iam <https://gist.github.com/82628a798f0c750b9731361b8a46e7c7>
- python38Packages.google-cloud-iot <https://gist.github.com/145ea7c4a0dbfcda745dbdf136bcd7a5>
- python38Packages.google-cloud-kms <https://gist.github.com/d68d9952106330de88ab1669a89289e0>
- python38Packages.google-cloud-language <https://gist.github.com/a4406131e2f45d0e6e0eb25162bafb3e>
- python38Packages.google-cloud-logging <https://gist.github.com/7806002eeb15dff81c1316bb70c8ed0f>
- python38Packages.google-cloud-monitoring <https://gist.github.com/1b2231362072d8827846bf8a30cc032d>
- python38Packages.google-cloud-org-policy <https://gist.github.com/bd6fb6c3a46dec9c71cf29874686cefc>
- python38Packages.google-cloud-os-config <https://gist.github.com/3841bc7633ed9c58784a4d54dfd28387>
- python38Packages.google-cloud-pubsub <https://gist.github.com/962593c35d05b6530170579fb26b7690>
- python38Packages.google-cloud-redis <https://gist.github.com/19c9b02d31bce00f6d852ccb5ac066d5>
- python38Packages.google-cloud-resource-manager <https://gist.github.com/b78eb42eef6903e892cdd081d8cfeca5>
- python38Packages.google-cloud-runtimeconfig <https://gist.github.com/d0ea20f985916da389171d12ce9f7f69>
- python38Packages.google-cloud-secret-manager <https://gist.github.com/49a18a0db06223a5128201a85e70f5ea>
- python38Packages.google-cloud-securitycenter <https://gist.github.com/9e58b89aadd6c528950d0d59ddf83757>
- python38Packages.google-cloud-spanner <https://gist.github.com/1f6051978e01f8a18cafb039baf08ec0>
- python38Packages.google-cloud-speech <https://gist.github.com/615045290bbd5007dfc9803343573ef8>
- python38Packages.google-cloud-storage <https://gist.github.com/8b39533a2fb5ad67c28935823eef82b6>
- python38Packages.google-cloud-tasks <https://gist.github.com/6114e631a2f130d923f12cd8c3188ac2>
- python38Packages.google-cloud-texttospeech <https://gist.github.com/6b868b56952308ab86bf01b89367939e>
- python38Packages.google-cloud-trace <https://gist.github.com/f6595dd46553b549d190f8505a11f299>
- python38Packages.google-cloud-translate <https://gist.github.com/4b058195bec522ee07d0129b62b66f3c>
- python38Packages.google-cloud-videointelligence <https://gist.github.com/4ad1b6d2d515e356ae7cb28554b1ecb5>
- python38Packages.google-cloud-vision <https://gist.github.com/e975022847d63869ff5748b32d627750>
- python38Packages.google-cloud-websecurityscanner <https://gist.github.com/5711e37cb7a276e84ac6a00864ce8cbb>
- python38Packages.googleapis-common-protos <https://gist.github.com/78cae4510fb93957db1ecaee45d0c7e3>
- python38Packages.grpc_google_iam_v1 <https://gist.github.com/77e967758b06b9600f0ca082d0e10c2b>
- python38Packages.oauthenticator <https://gist.github.com/3822958004481764df30dfa4dfec5ce2>
- python38Packages.pathy <https://gist.github.com/cb8bcfc6e17425b5cc712d5aabe10313>
- python38Packages.proto-plus <https://gist.github.com/8a6a1e458277a85da9ec291d9ba8d603>
- python38Packages.pydrive <https://gist.github.com/d0dc551229d1075e9f5861da6bff9d36>
- python38Packages.weboob <https://gist.github.com/0d664d3c29538d756e3619fc5661ce82>
- python38Packages.woob <https://gist.github.com/37a8fb681405e3e3bc03efee985eb19b>
- python39Packages.beancount <https://gist.github.com/0ed8c44c00abc0bc0e72b402c9c038b0>
- python39Packages.beancount_docverif <https://gist.github.com/eded7314c93651b50d79439390c1bbef>
- python39Packages.chirpstack-api <https://gist.github.com/c3b219c9d6d73ffff2862f6ed1e2ba18>
- python39Packages.cirq-google <https://gist.github.com/f0e896170ab1f27fb77ce47888923863>
- python39Packages.drivelib <https://gist.github.com/e8c9da8165fd4e6195642cbacb030844>
- python39Packages.goobook <https://gist.github.com/f4a457f63c224477797ba46cfed7b881>
- python39Packages.google-api-core <https://gist.github.com/a8ed2e34b1c56b178fb741d8ee4e2dd2>
- python39Packages.google-api-python-client <https://gist.github.com/e92fd0634e4caaf56e0d1170b8ba0c28>
- python39Packages.google-cloud-access-context-manager <https://gist.github.com/4856828f54426bda4c7017e5ab3d88bf>
- python39Packages.google-cloud-asset <https://gist.github.com/98d3a2d437e3bc3ac6f38e68f027de51>
- python39Packages.google-cloud-automl <https://gist.github.com/a8a16f5c00d17b22d4b32177bf289959>
- python39Packages.google-cloud-bigquery <https://gist.github.com/aa050d1c3939a7a41b38ca88727d61b6>
- python39Packages.google-cloud-bigquery-datatransfer <https://gist.github.com/d53f412992d3ee4001b1679e3f147cc5>
- python39Packages.google-cloud-bigtable <https://gist.github.com/c76ced781760319e9e5292674bf796c2>
- python39Packages.google-cloud-container <https://gist.github.com/5ccd4856fc27b06bafb2784980e16692>
- python39Packages.google-cloud-core <https://gist.github.com/6e50a37f30d9fd2a124078b9f15c2a27>
- python39Packages.google-cloud-dataproc <https://gist.github.com/4772c701d8645cc43f25c9cb2a1ff652>
- python39Packages.google-cloud-datastore <https://gist.github.com/2dc8e1be42e316181f7207e314e0eaf7>
- python39Packages.google-cloud-dlp <https://gist.github.com/e92b2a7bb2bdad40c68d906ccb69b94a>
- python39Packages.google-cloud-dns <https://gist.github.com/d6627b869b512441cf4230d506562283>
- python39Packages.google-cloud-error-reporting <https://gist.github.com/e5a8647bf9532ceef44809c934a9d21f>
- python39Packages.google-cloud-firestore <https://gist.github.com/6f3127397b4f3287d26a1c9087c32547>
- python39Packages.google-cloud-iam <https://gist.github.com/ffb20941d4cae04585256d10539788b3>
- python39Packages.google-cloud-iot <https://gist.github.com/04a0d7dd229a6b66e25e566929ccbd69>
- python39Packages.google-cloud-kms <https://gist.github.com/6a6d42606a558fe395ed21ecba5f8069>
- python39Packages.google-cloud-language <https://gist.github.com/ddd9c167091e91c7e2da43c088ad97e6>
- python39Packages.google-cloud-logging <https://gist.github.com/608802d2b22b903887f3716b866275ce>
- python39Packages.google-cloud-monitoring <https://gist.github.com/472e6e26e7952c343c18831681003d0c>
- python39Packages.google-cloud-org-policy <https://gist.github.com/80f889c7b08d5d5c00d6afcd69c691a6>
- python39Packages.google-cloud-os-config <https://gist.github.com/adaed44678c4158f3b4a2318bbd5e7fc>
- python39Packages.google-cloud-pubsub <https://gist.github.com/98613b64790eb473535762227e4ae2b4>
- python39Packages.google-cloud-redis <https://gist.github.com/59de1a590ba3ebcad7881cea6d8e358c>
- python39Packages.google-cloud-resource-manager <https://gist.github.com/6cae59c8a4d2a4ab13207ca21d77e5a9>
- python39Packages.google-cloud-runtimeconfig <https://gist.github.com/5cae64f63540ec5305aaf44b8f0bfd5e>
- python39Packages.google-cloud-secret-manager <https://gist.github.com/0b8cefadfaf3faeb2231e321a17b8626>
- python39Packages.google-cloud-securitycenter <https://gist.github.com/aec1186f8dbc4ac682f4c568aa6963cf>
- python39Packages.google-cloud-spanner <https://gist.github.com/4a09af1996bc85d5163f5caba50a2ea2>
- python39Packages.google-cloud-speech <https://gist.github.com/c0d3026428f4d1b2e7cb4bf9c990c5cd>
- python39Packages.google-cloud-storage <https://gist.github.com/367d95a3e5e6c95338b8a08a76e8131c>
- python39Packages.google-cloud-tasks <https://gist.github.com/f9ae448c290fcf58c63de6a9396a6281>
- python39Packages.google-cloud-texttospeech <https://gist.github.com/07e74966f865ca353f67ea54867c389b>
- python39Packages.google-cloud-trace <https://gist.github.com/df7c85acfbffd34b9348144fc925c4dd>
- python39Packages.google-cloud-translate <https://gist.github.com/acfadb32fd3a761f7ae21ef426499ba7>
- python39Packages.google-cloud-videointelligence <https://gist.github.com/5a0d9a79bee9c0bf391a8760d0d2f68e>
- python39Packages.google-cloud-vision <https://gist.github.com/e0d28508d457dc5cb878ced5168e4e18>
- python39Packages.google-cloud-websecurityscanner <https://gist.github.com/fb5a954142bb1bb847d9e280956b247d>
- python39Packages.googleapis-common-protos <https://gist.github.com/b051b89d84a607e02cf59074c8176821>
- python39Packages.grpc_google_iam_v1 <https://gist.github.com/46b8fcbbf150a6362092e691deb1b81f>
- python39Packages.oauthenticator <https://gist.github.com/0289669aff60017dc036258dc27c1cb3>
- python39Packages.proto-plus <https://gist.github.com/b0c581a065fe12f44def302bd76840a6>
- python39Packages.pydrive <https://gist.github.com/feea431df33688fbfb3e4164a4484ac3>
- python39Packages.weboob <https://gist.github.com/b51fa787a6e4327955dc57fa19245826>
- python39Packages.woob <https://gist.github.com/6f6a21f44e2b44c8bd13b24115efead8>
- wal_e <https://gist.github.com/ac6f9789924dae6220704ed2cbe61fca>

  32 packages skipped due to time constraints:

- home-assistant
- kmymoney
- or-tools
- python38Packages.arviz
- python38Packages.baselines
- python38Packages.dm-sonnet
- python38Packages.edward
- python38Packages.graph_nets
- python38Packages.mask-rcnn
- python38Packages.optuna
- ...

  1 package built successfully:

- abseil-cpp

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
