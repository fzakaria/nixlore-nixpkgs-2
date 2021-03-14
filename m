From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: fix build input propagation
Date: Sun, 14 Mar 2021 15:08:40 +0000
Message-ID: <116317.c798923719@nixpkgs.nixlore.dev>
In-Reply-To: <116317@nixpkgs.nixlore.dev>
References: <116317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116317#issuecomment-798923719
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116317` at 94f671c8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  44 packages marked as broken and skipped:

- linuxPackages-libre.sysdig
- linuxPackages_4_4.sysdig
- linuxPackages_4_9.sysdig
- linuxPackages_hardkernel_4_14.sysdig
- linuxPackages_hardkernel_latest.sysdig
- linuxPackages_latest-libre.sysdig
- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.optuna
- ...

  32 packages skipped due to time constraints:

- google-cloud-cpp
- kmymoney
- linuxPackages_4_14.sysdig
- linuxPackages_4_19.sysdig
- linuxPackages_5_10.sysdig
- linuxPackages_5_11.sysdig (linuxPackages_latest.sysdig)
- linuxPackages_hardened.sysdig
- linuxPackages_latest_xen_dom0.sysdig
- linuxPackages_latest_xen_dom0_hardened.sysdig
- linuxPackages_lqx.sysdig
- ...

  90 packages built successfully:

- beancount <https://gist.github.com/40cd04593fd0b663e13a996770c7825c> (python38Packages.beancount)
- bear <https://gist.github.com/b28094f88f55ccc9a53c95dd52c5a325>
- deja-dup <https://gist.github.com/32107c1397d0ff76383c359eb35c0e2d>
- duplicity <https://gist.github.com/710303cf5da311921d8ae0a9fd0175b3>
- duply <https://gist.github.com/6c1c1edc843ac6ceaa607a7fa27439b6>
- dvc-with-remotes <https://gist.github.com/59ee29e3207be237487bf4194c68ad47>
- fava <https://gist.github.com/6b6aba0dc1a00717d53ed0b140e1367f>
- gcalcli <https://gist.github.com/95e3ac2ea1de4f7af48827ce3715ac24>
- grpc <https://gist.github.com/58bb9712eaa8a5efdadbfe781ade084e>
- ledger2beancount <https://gist.github.com/992eb5fb30079871570001d73e6684a4>
- lieer <https://gist.github.com/ece8c74e2801af66a5c5d1c805b50d7e>
- linuxPackages.sysdig <https://gist.github.com/e16f309760558e57b07f93da0042e427> (linuxPackages_5_4.sysdig)
- linuxPackages_latest_hardened.sysdig <https://gist.github.com/6f6fe585072f5135f637b089f779846d>
- linuxPackages_xen_dom0_hardened.sysdig <https://gist.github.com/ad93092f00c8f7a13ca9ddc16d92e40c>
- murmur <https://gist.github.com/a5ed008c8bed11b3656a7633cb170024>
- python38Packages.beancount_docverif <https://gist.github.com/a01306931cdaad14fcae24fbb30580e6>
- python38Packages.chirpstack-api <https://gist.github.com/1749377103d1b3ecc331c625731f66c6>
- python38Packages.cirq <https://gist.github.com/f6b5a9ad80f8054a620252cb66f1ee75>
- python38Packages.goobook <https://gist.github.com/b7638041707ba47f2b0fedf63a747338>
- python38Packages.google-api-core <https://gist.github.com/03b07737a1c33424d2a18b43f2ac6d1c>
- python38Packages.google-api-python-client <https://gist.github.com/26a1871ffe785380697bf4e557b19a09>
- python38Packages.google-cloud-access-context-manager <https://gist.github.com/358a5b7b91c1e5a5eec4ed7b8867e04b>
- python38Packages.google-cloud-asset <https://gist.github.com/50e9e6cf3545b8fc0f0c0b34b53725af>
- python38Packages.google-cloud-automl <https://gist.github.com/9d86edfe338e81b52c6ea5c294cc6a1d>
- python38Packages.google-cloud-bigquery-datatransfer <https://gist.github.com/e9090c28febba16ac8676d4105ed715e>
- python38Packages.google-cloud-bigtable <https://gist.github.com/02793c62995b7c91c97b5bb89c0cf897>
- python38Packages.google-cloud-container <https://gist.github.com/4d34bd007196fecb0ed37e4039434e96>
- python38Packages.google-cloud-core <https://gist.github.com/671a4ba6f0e86ecd4ea5bdd4a25a7749>
- python38Packages.google-cloud-dataproc <https://gist.github.com/e338e6d2bb0bf4042f2a53dad2737805>
- python38Packages.google-cloud-datastore <https://gist.github.com/9b1a43a89658ccc485f2a7f60841deb7>
- python38Packages.google-cloud-dlp <https://gist.github.com/a6d624112678ffd2d3f69bd156927e82>
- python38Packages.google-cloud-dns <https://gist.github.com/d4f703909d813e775425cdebe62c0d9a>
- python38Packages.google-cloud-error-reporting <https://gist.github.com/e1d3a503b59704f9997adb983b086995>
- python38Packages.google-cloud-firestore <https://gist.github.com/c086483f6d374158babddecab54fef09>
- python38Packages.google-cloud-iam <https://gist.github.com/2d1ac17a39700541618f15e241d34b56>
- python38Packages.google-cloud-iot <https://gist.github.com/0487645e2884cd54f83ae66843cd6587>
- python38Packages.google-cloud-kms <https://gist.github.com/9bc9adbb13a5978a9233701c6cb49626>
- python38Packages.google-cloud-language <https://gist.github.com/83f5ebfb9a3f6090390f0d63abf6e36d>
- python38Packages.google-cloud-logging <https://gist.github.com/0c66bac95ec93cce4017360e1c1edd4b>
- python38Packages.google-cloud-monitoring <https://gist.github.com/7ff97197690bee92bf861c96a206b57b>
- python38Packages.google-cloud-org-policy <https://gist.github.com/fb636809e68fb6a83244bc186befe60a>
- python38Packages.google-cloud-os-config <https://gist.github.com/6a973abe531840ecf4073ee65fa70a09>
- python38Packages.google-cloud-pubsub <https://gist.github.com/47ce38683ed0fa483de8b39ecffed05f>
- python38Packages.google-cloud-redis <https://gist.github.com/0146a1b35cb410b21a4179ff8d9f9bf5>
- python38Packages.google-cloud-resource-manager <https://gist.github.com/e5926df7adaa21459db3692947546137>
- python38Packages.google-cloud-runtimeconfig <https://gist.github.com/ad90295c6254272f1ba8e14f1a5fde2f>
- python38Packages.google-cloud-secret-manager <https://gist.github.com/a225bfa4e61bbbd3279127d478adf0f9>
- python38Packages.google-cloud-securitycenter <https://gist.github.com/e54a2e038da723b24bf838a90296f283>
- python38Packages.google-cloud-spanner <https://gist.github.com/37ba0684097a3c1776a67701acee1cbf>
- python38Packages.google-cloud-speech <https://gist.github.com/dff4da9644d7c3b9f153ca9c5d7290e9>
- python38Packages.google-cloud-storage <https://gist.github.com/6161f55bb43264e8e80b1dfd438aaa10>
- python38Packages.google-cloud-tasks <https://gist.github.com/72331c454dd339092c5fa7d90d57538b>
- python38Packages.google-cloud-texttospeech <https://gist.github.com/b2eab503bdd2449e288461636d82082c>
- python38Packages.google-cloud-trace <https://gist.github.com/885fa78f7d74bc9d7f09800d8194212b>
- python38Packages.google-cloud-translate <https://gist.github.com/ddd90be6e4ef8cc582a0fba3c2c63f2d>
- python38Packages.google-cloud-videointelligence <https://gist.github.com/2c840c1e02e84c367bc8930b81371409>
- python38Packages.google-cloud-vision <https://gist.github.com/b579bfd36234d792b3ff40fc928a18a0>
- python38Packages.google-cloud-websecurityscanner <https://gist.github.com/ea7d5afcbe3cf8dd68e3ed0e582ff5bb>
- python38Packages.googleapis-common-protos <https://gist.github.com/fa72b0795a2215324982b32f6225fc1a>
- python38Packages.grpc_google_iam_v1 <https://gist.github.com/093d066a9d856f5bef191791b983239d>
- python38Packages.labelbox <https://gist.github.com/8261d313bffedb19e85483e316160392>
- python38Packages.oauthenticator <https://gist.github.com/511f85fc437c2419a2da708e9bfd7755>
- python38Packages.proto-plus <https://gist.github.com/c6bd1f7c0f75a61b91252a6f3f12a3d7>
- python38Packages.pydrive <https://gist.github.com/b08bd861636cdda52015845425a81b4e>
- python38Packages.weboob <https://gist.github.com/5e57a05390961490d1252f4ca8d66dc0>
- python39Packages.beancount <https://gist.github.com/1155cdf536177c0803fe2b522af8270a>
- python39Packages.beancount_docverif <https://gist.github.com/9aae60eb63fc21039177009652ad8b0e>
- python39Packages.chirpstack-api <https://gist.github.com/14d252253f58545ef32f8814ad8ebb11>
- python39Packages.cirq <https://gist.github.com/e4dc09588d5604d73e3feb7231785eb4>
- python39Packages.goobook <https://gist.github.com/03aa2eafcff661e87ccf04dfaeeca398>
- python39Packages.google-api-core <https://gist.github.com/6c56574775eadff074ff7327fcb88ed7>
- python39Packages.google-api-python-client <https://gist.github.com/ba9e28c48b447f17309644c3b9fa424f>
- python39Packages.google-cloud-access-context-manager <https://gist.github.com/69e9a62ca9a7793ec243a86fddbe5031>
- python39Packages.google-cloud-bigtable <https://gist.github.com/2790744fea575bf65f7e27a211d8b259>
- python39Packages.google-cloud-core <https://gist.github.com/e8364d928a9e956d738e49bee5c94871>
- python39Packages.google-cloud-dns <https://gist.github.com/b0f4079eb6f27368c7a9e57c9795079c>
- python39Packages.google-cloud-firestore <https://gist.github.com/512553857670262e7b01783ece8b675d>
- python39Packages.google-cloud-logging <https://gist.github.com/17e3e98e8079b00ff2a7acfeba1bd229>
- python39Packages.google-cloud-org-policy <https://gist.github.com/8bb31a5f652298a82dad97dea59251d5>
- python39Packages.google-cloud-resource-manager <https://gist.github.com/223c986eefb4946d278a05dea0fc874c>
- python39Packages.google-cloud-runtimeconfig <https://gist.github.com/2bfc83277584d9c9db3299c64d5cea32>
- python39Packages.google-cloud-trace <https://gist.github.com/5854f5314178b5f40caaa5903142bdb2>
- python39Packages.google-cloud-videointelligence <https://gist.github.com/d6378b1b561b24df61259a8ec2dce3a7>
- python39Packages.googleapis-common-protos <https://gist.github.com/1867eec0ee68c264ebc7492e96f2ef1a>
- python39Packages.grpc_google_iam_v1 <https://gist.github.com/65f22bdb09f01aff5ad75f74b4d3b65c>
- python39Packages.oauthenticator <https://gist.github.com/26a469589c5cf736665a4da92bd4a4db>
- python39Packages.proto-plus <https://gist.github.com/8c2d3f017eea63a4fe4590f5153aa442>
- python39Packages.pydrive <https://gist.github.com/25bad1a0ec389e5b43bf3856658b03c2>
- python39Packages.weboob <https://gist.github.com/0bb58a995a0066ccd10b8c971eb99cf3>
- wal_e <https://gist.github.com/b6a863c13eed931cfd17cb919f2fd49a>

  3 suggestions:

- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

which is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/applications/networking/mumble/default.nix:24:5:
```
   |
24 |     buildInputs = [ boost protobuf avahi ]
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/mumble/default.nix:19:12:
```
   |
19 |       ++ [ ./fix-rnnoise-argument.patch ];
   |            ^
```
- warning: unused-argument

Unused argument: `c-ares`.
Near pkgs/applications/networking/mumble/default.nix:9:30:
```
  |
9 | , grpcSupport ? false, grpc, c-ares, abseil-cpp, which
  |                              ^
```
