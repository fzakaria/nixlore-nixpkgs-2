From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python_magic: 0.4.22 -> 0.4.24
Date: Thu, 29 Jul 2021 21:22:17 +0000
Message-ID: <132000.c889468994@nixpkgs.nixlore.dev>
In-Reply-To: <132000@nixpkgs.nixlore.dev>
References: <132000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132000#issuecomment-889468994
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132000` at ac99e746 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  49 packages failed to build:

- alot <https://gist.github.com/957967b52a9718f3e79ee9e77edb51b1> (python39Packages.alot)
- ansible <https://gist.github.com/1748b4f3435caf608c4a286ae280b037> (ansible_2_11 ,python39Packages.ansible-core)
- ansible-lint <https://gist.github.com/28860776315619cfafdb8cab6bb20021> (python39Packages.ansible-lint)
- ansible_2_10 <https://gist.github.com/54e8948cbc5fd62feba17f0c4a561954> (python39Packages.ansible-base)
- beancount <https://gist.github.com/eaab7e92c27fb5bb0c2b5bab03cb5fca> (python39Packages.beancount)
- diffoscopeMinimal <https://gist.github.com/dfbf91bf5d6cb2d4c400938baa17a6e1>
- fava <https://gist.github.com/a5f4731e00c53a3331239474d6ae711d>
- hfinger <https://gist.github.com/50b945a0e6fd538f783bacca6e9372d2>
- home-assistant <https://gist.github.com/7bdc6730c3410b24a6a7c3e89a2de71b>
- ledger2beancount <https://gist.github.com/3e442e31e7f5eb91a3a9d517cae9f587>
- mastodon-archive <https://gist.github.com/4c64044ca84372d2bab44a014bf3b37d>
- mautrix-signal <https://gist.github.com/6b7b3195e2860b5df05544373f3994e2>
- mautrix-telegram <https://gist.github.com/a749b58795857c071c5987b21511305e>
- passExtensions.pass-import <https://gist.github.com/d8f1f532267a2c4eeb71d9fcf1084ac8>
- python38Packages.alot <https://gist.github.com/ef3318407a902a8228bd77f65f010a76>
- python38Packages.ansible-base <https://gist.github.com/0a7acaa5e787c6d1702f18a109e86477>
- python38Packages.ansible-core <https://gist.github.com/d69906320801e4ca71dd6c0781c49064>
- python38Packages.ansible-lint <https://gist.github.com/44c61e427e08cac78b4a466d02c38ad8>
- python38Packages.beancount <https://gist.github.com/6af4183ec9ae9b2ae6be552cba714da7>
- python38Packages.beancount_docverif <https://gist.github.com/b02d8abbd2e275f03b8bb0cb08d7ed67>
- python38Packages.django-versatileimagefield <https://gist.github.com/5634329e3e815ceb7f1ab6f870d72864>
- python38Packages.geoip2 <https://gist.github.com/269fb5ae15d5aca3b3738276f86e5ec9>
- python38Packages.karton-classifier <https://gist.github.com/4087a88012c198c7adc0fdc349e99208>
- python38Packages.mastodon-py <https://gist.github.com/1ac453077ce1ae560f7908cc90b2c69c>
- python38Packages.mocket <https://gist.github.com/ea419c243a5ad9b5c7bb53ae891b8cdf>
- python38Packages.pushbullet <https://gist.github.com/53aeaab07bfdc1e5ff63eafaef5a237d>
- python38Packages.pysnow <https://gist.github.com/b8b0cb1897ecafdfe12132c99a0e4bc5>
- python38Packages.python_magic <https://gist.github.com/a0240eb83a8125e845ad5079a64ea14d>
- python38Packages.relatorio <https://gist.github.com/1e076ff5d0501bd8dcaba58c33ceb29f>
- python38Packages.sopel <https://gist.github.com/4394e88a8003686cbac032502345bf11>
- python38Packages.trytond <https://gist.github.com/7cee34eb78a13663e43d035c8d442e6a>
- python38Packages.ttp <https://gist.github.com/ea230bd714ae2896e986faa500d40ba6>
- python39Packages.beancount_docverif <https://gist.github.com/4a3b39ffa6ddfb2292890b4c80c256d6>
- python39Packages.django-versatileimagefield <https://gist.github.com/d1041f4497efc27479b89e00a9135a96>
- python39Packages.geoip2 <https://gist.github.com/bf822cc14bdd14fa200104f624e2c40a>
- python39Packages.karton-classifier <https://gist.github.com/a3874fe3da29e597c5bff884c5ffc443>
- python39Packages.mastodon-py <https://gist.github.com/85abeca847e6bad1315bfb55d9886a7c>
- python39Packages.mocket <https://gist.github.com/e91487fc64d9d1d3fa66eadcaec191fc>
- python39Packages.pushbullet <https://gist.github.com/87a5d5892491b1adaf91dfc7f7cbaa05>
- python39Packages.pysnow <https://gist.github.com/21fcf72bd82cf6d7634fffbf0507c99f>
- python39Packages.python_magic <https://gist.github.com/7acdb3dfd25c1e76f7d82fe78ac0d3bc>
- python39Packages.relatorio <https://gist.github.com/cd0d58e4e78866253968bf9bf3e52441>
- python39Packages.sopel <https://gist.github.com/e08e1ae0642d20bef0171a74c379edf8>
- trytond <https://gist.github.com/a0b528699acb501f6b658a0e759cdefe> (python39Packages.trytond)
- ttp <https://gist.github.com/1fbd06311e8f777f1f3329ec424312ff> (python39Packages.ttp)
- s3cmd <https://gist.github.com/a1a749311f69c0176b6fc3ba3a52a74c>
- steck <https://gist.github.com/3d83f2e2ab353e379e7173c0bc386ffa>
- urlwatch <https://gist.github.com/0da55a5e2c4758fb97fbadbdc5dc3adb>
- weechatScripts.weechat-matrix <https://gist.github.com/34d623e64d06181d400ab1144ed7f092>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/python-magic/default.nix:35:3:
```
   |
35 |   meta = {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/python-magic/default.nix:23:5:
```
   |
23 |     (substituteAll {
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132000` at ac99e746 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  53 packages failed to build:

- alot <https://gist.github.com/f5b80cdf8b497beef24a98ee18f0ce52> (python39Packages.alot)
- ansible <https://gist.github.com/8b4e952eb6cd5e84b198aa52f48eb643> (ansible_2_11 ,python39Packages.ansible-core)
- ansible-lint <https://gist.github.com/7a5c75691c979f5051917f4d739603d4> (python39Packages.ansible-lint)
- ansible_2_10 <https://gist.github.com/7671e4b520765689a227ada31f286501> (python39Packages.ansible-base)
- beancount <https://gist.github.com/6a5ca85425ced9e2359b7e5c238644e5> (python39Packages.beancount)
- diffoscope <https://gist.github.com/6a37065bdfc75a9aecf0988bed7c0814>
- diffoscopeMinimal <https://gist.github.com/639416ef36dd9452fe2a69187a4c7f2a>
- fava <https://gist.github.com/1daccc861c6bf0600e4cbe540ba551cc>
- hfinger <https://gist.github.com/845b695022ea9f32f5e9d6a2874921b8>
- home-assistant <https://gist.github.com/5e858f2dec5ab520b94b547f65b7c27b>
- ledger2beancount <https://gist.github.com/de4620faebdc63673c845cb7670e4a34>
- lutris <https://gist.github.com/3755025993236b20a3bab18d03bb9341>
- lutris-free <https://gist.github.com/2c99d75e4b135cc86b2e857fa6bab88a>
- lutris-unwrapped <https://gist.github.com/266cca791508076e7d65c7e3aedc1245>
- mastodon-archive <https://gist.github.com/ee8a0a995df8786e7cda79d5a5c0ec57>
- mautrix-signal <https://gist.github.com/fb1a6399e311cf95f00af15459ace6bd>
- mautrix-telegram <https://gist.github.com/3700bf99eff33478386a3c6b0c6bd735>
- passExtensions.pass-import <https://gist.github.com/06782004f9c229e007e7c00aca33ac6b>
- python38Packages.alot <https://gist.github.com/53e2df915a15c786e538d27bcbb495b9>
- python38Packages.ansible-base <https://gist.github.com/13f59702ae0a14d793cca14cf19660f9>
- python38Packages.ansible-core <https://gist.github.com/9b15fad7e0ff51e4923d8721e1e99fc2>
- python38Packages.ansible-lint <https://gist.github.com/1e4e0ac0dc28cc274c50ada2a8ed52a8>
- python38Packages.beancount <https://gist.github.com/d7eedd864d535d5ae352a52d0b706050>
- python38Packages.beancount_docverif <https://gist.github.com/5b09c93b024ca87b25247d95fb6f8e27>
- python38Packages.django-versatileimagefield <https://gist.github.com/75a25243b137c2edc88677c99560c899>
- python38Packages.geoip2 <https://gist.github.com/73b6eca5c667e0d8c47629b6611251fa>
- python38Packages.karton-classifier <https://gist.github.com/0cfaada74ba6850677ee41f7ff235bda>
- python38Packages.mastodon-py <https://gist.github.com/94c23a23eca9acb3e9088d9473895165>
- python38Packages.mocket <https://gist.github.com/51270cb5bb1603e5af8301a2ce9bf7d6>
- python38Packages.pushbullet <https://gist.github.com/28b24be750f55acdefc9a1e7b41825ac>
- python38Packages.pysnow <https://gist.github.com/df4e5f7b11c2943d82f0185dbc0c4599>
- python38Packages.python_magic <https://gist.github.com/6cca49ab5ea7746d835d58b0517b8159>
- python38Packages.relatorio <https://gist.github.com/49ea7e39ece6b117a485b38aa70d00eb>
- python38Packages.sopel <https://gist.github.com/ac1bae68877770b96f29ea46c2fe1053>
- python38Packages.trytond <https://gist.github.com/223ddb01db323a0faaeb4a22699fe7a5>
- python38Packages.ttp <https://gist.github.com/0debaa8160ac6112b2e456ef613b38f1>
- python39Packages.beancount_docverif <https://gist.github.com/330dc3154927661cb27c1a4cc6025e0b>
- python39Packages.django-versatileimagefield <https://gist.github.com/9469997351fca2d7eab19b0bd35f4d9c>
- python39Packages.geoip2 <https://gist.github.com/dd5837a67df871747060a2e31a5431ae>
- python39Packages.karton-classifier <https://gist.github.com/d18ab86b216208bbc7a022c17966f1c1>
- python39Packages.mastodon-py <https://gist.github.com/49d2f85812b5b0eac3d9887a5626cd17>
- python39Packages.mocket <https://gist.github.com/9ed4332457545c0118c1e28c747b9763>
- python39Packages.pushbullet <https://gist.github.com/2af875cc7c5761c08f1cff2e2d081500>
- python39Packages.pysnow <https://gist.github.com/6de5c207be8b14f5ef06bba4984d6339>
- python39Packages.python_magic <https://gist.github.com/40214b5708e255e1be13dd533dbbee20>
- python39Packages.relatorio <https://gist.github.com/bc1f55309c8427a9ec5dddf31710f58e>
- python39Packages.sopel <https://gist.github.com/ce96de04c25c6ea6afe0a864b575e6a9>
- trytond <https://gist.github.com/e10c94ba342c7149157e154b403296d0> (python39Packages.trytond)
- ttp <https://gist.github.com/ab43f0d42f2e4a9f31fc83802d76f666> (python39Packages.ttp)
- s3cmd <https://gist.github.com/fc2e410bd0952cae378dcf6d5408283f>
- steck <https://gist.github.com/4ff1a5be594476ba53f152c01c2cbf7c>
- urlwatch <https://gist.github.com/c127d5a77ee5d537b226ec9056fe894b>
- weechatScripts.weechat-matrix <https://gist.github.com/932969c5bb3df63732fd1589b6462f14>

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/python-modules/python-magic/default.nix:23:5:
```
   |
23 |     (substituteAll {
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/python-magic/default.nix:35:3:
```
   |
35 |   meta = {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
