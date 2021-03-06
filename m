From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python_magic: fix build and run tests
Date: Sat, 06 Mar 2021 16:08:44 +0000
Message-ID: <115260.c791979292@nixpkgs.nixlore.dev>
In-Reply-To: <115260@nixpkgs.nixlore.dev>
References: <115260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115260#issuecomment-791979292
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115260` at 6c3b5c19 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- python37Packages.geoip2 <https://gist.github.com/2c54b6f7f596d5e9632625d391d33f53>
- python37Packages.mocket <https://gist.github.com/f13eaadde0c598c74416e9269e66bccb>
- python37Packages.sopel <https://gist.github.com/c4e31c903e14cbdc228b3084f7dc6e36>
- python38Packages.geoip2 <https://gist.github.com/8816ec8afacb58b7a5f78e4a104f4f75>
- python38Packages.mocket <https://gist.github.com/160ccf723b5e8ec13779544c5417faf0>
- python38Packages.sopel <https://gist.github.com/3a0190ec4c107d61a9f61f3a6c152a35>
- python39Packages.geoip2 <https://gist.github.com/80b90541e8849c732bd047e4cb152077>
- python39Packages.mocket <https://gist.github.com/07110d466fb46b62e22e46814d588bdc>
- python39Packages.sopel <https://gist.github.com/d0f49b2637a85dea2a872212de6d3008>

  33 packages built:

- alot <https://gist.github.com/1a17cbfa3b700ce6fa5e831665da8683> (python38Packages.alot)
- beancount <https://gist.github.com/b36b482a072cd132ff7cc39e30c40cf1> (python38Packages.beancount)
- diffoscope <https://gist.github.com/5e5e05fdfda038477e052683ce193e71>
- fava <https://gist.github.com/6f4fad6ece6cad52860c992bf008f6d4>
- ledger2beancount <https://gist.github.com/453a5fbb0f633a1e8489976373634d83>
- mautrix-telegram <https://gist.github.com/aed3346a68857dc1747b3601da4f0cdd>
- python37Packages.alot <https://gist.github.com/e20e24a2e9133c38b0eaa4d251241497>
- python37Packages.beancount <https://gist.github.com/21c598e43586cf0ae99ba3143c7a3013>
- python37Packages.beancount_docverif <https://gist.github.com/f80aa553dfe35f44913f15177d170dc5>
- python37Packages.django-versatileimagefield <https://gist.github.com/f582a9cfa72a68a1cb6c9bc106ed7b8d>
- python37Packages.pushbullet <https://gist.github.com/fdacd3428afec1e144bf99ef31e30bd8>
- python37Packages.pysnow <https://gist.github.com/bf848ec56024c8e415ce02d98f2a63fa>
- python37Packages.python_magic <https://gist.github.com/51a6654e352ec3b9a97742897663a06c>
- python37Packages.relatorio <https://gist.github.com/a282d5c87dc229e8a8cf941105c16c32>
- python37Packages.trytond <https://gist.github.com/cf6791552a801a43b66a6a622a5d0ae2>
- python38Packages.beancount_docverif <https://gist.github.com/65cd325a2e9f725498d8f2c8a1b2805c>
- python38Packages.django-versatileimagefield <https://gist.github.com/a7f045253460303001aa9a48fd9232f1>
- python38Packages.pushbullet <https://gist.github.com/6a6b07ea140c4e5f78abc3d863721352>
- python38Packages.pysnow <https://gist.github.com/0aab167330a7cea0683b1b4d23087655>
- python38Packages.python_magic <https://gist.github.com/70c13f31543033d97ffb40923cbc3917>
- python38Packages.relatorio <https://gist.github.com/3dd7b65bcb5a1944a624fada64e8e79a>
- trytond <https://gist.github.com/be93b0cfa0ff6d068e50c87c3607931e> (python38Packages.trytond)
- python39Packages.alot <https://gist.github.com/4d75655504beac20f90042cc882d3666>
- python39Packages.beancount <https://gist.github.com/d128f479c8d452909051cdca77a3027e>
- python39Packages.beancount_docverif <https://gist.github.com/0affe55435e44c6cecf0e71ca4777465>
- python39Packages.django-versatileimagefield <https://gist.github.com/5cde491cfe272635d6ac6bad96cce600>
- python39Packages.pushbullet <https://gist.github.com/4c248c6b3668fad2fb2a6dea6cb942f7>
- python39Packages.python_magic <https://gist.github.com/2d8e4a91d8840ab759230800495f87e7>
- python39Packages.relatorio <https://gist.github.com/805e83102ede08d8cf0a74f67d222088>
- python39Packages.trytond <https://gist.github.com/a4b0a7824fe9dad1ca9ff8b81de5d8fc>
- s3cmd <https://gist.github.com/85b9c730688f89905acd50c7d81656a6>
- steck <https://gist.github.com/666506b48f593a3e06346764e6ddd39b>
- weechatScripts.weechat-matrix <https://gist.github.com/a63d65abf896641c61e511396a2aefee>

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

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/python-magic/default.nix:23:5:
```
   |
23 |     (substituteAll {
   |     ^
```
--------

Result of `nixpkgs-review pr 115260` at 6c3b5c19 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- fava <https://gist.github.com/b1c8c902622347f3e1994ae3daa8db3d>
- python37Packages.geoip2 <https://gist.github.com/5c98241841744dbbca2786457350cb9a>
- python37Packages.mocket <https://gist.github.com/e03d92c7d8bc726ae5cd85da1f098d05>
- python37Packages.sopel <https://gist.github.com/17c73e9041d528673b67a20cebb3868b>
- python38Packages.geoip2 <https://gist.github.com/38e150848117703b4a7b2b95a39b9498>
- python38Packages.mocket <https://gist.github.com/5194e9f598c55e5cdbd14139f27c58f9>
- python38Packages.sopel <https://gist.github.com/024f1d66b8406439f2157f1a22698320>
- python39Packages.geoip2 <https://gist.github.com/e8bdc123c29193955ce54873cbfe6af5>
- python39Packages.mocket <https://gist.github.com/e09fc1e71dfe76793f220144b2ad715e>
- python39Packages.sopel <https://gist.github.com/18284f49f2388847f251cceba641f421>

  32 packages built:

- alot <https://gist.github.com/533ded0620240d1b5bcaedd74074a59f> (python38Packages.alot)
- beancount <https://gist.github.com/c50abc4951e3f716c06a26361fcb1dcf> (python38Packages.beancount)
- diffoscope <https://gist.github.com/8a031d60e88ea6a55bc1f151c339b70d>
- ledger2beancount <https://gist.github.com/4a6fb9f0971137a1c27bceb3f6c11af4>
- mautrix-telegram <https://gist.github.com/2c76c3f55908c27f05e4d2e54069a15b>
- python37Packages.alot <https://gist.github.com/b72b066d9506276db77ae2539b4d3355>
- python37Packages.beancount <https://gist.github.com/0c7eb36c10ad216963afc2800494db91>
- python37Packages.beancount_docverif <https://gist.github.com/a081a6f4d40004aaadd0639f90343a54>
- python37Packages.django-versatileimagefield <https://gist.github.com/97ed906610fdfebf62d3f1308b33e5f6>
- python37Packages.pushbullet <https://gist.github.com/d6c0e8ba500b6589fbab452969cf4e61>
- python37Packages.pysnow <https://gist.github.com/4ca0584a329767d79a0060542f1a0d18>
- python37Packages.python_magic <https://gist.github.com/535b33ec20f2e1745fdffbb6ec85a706>
- python37Packages.relatorio <https://gist.github.com/cceaef3bff8ac986531675e42fcec254>
- python37Packages.trytond <https://gist.github.com/ae9c5b734056ee39721c6f3ac6a22890>
- python38Packages.beancount_docverif <https://gist.github.com/f6ebfc8f2ad8f08cb084edcc5641f8b1>
- python38Packages.django-versatileimagefield <https://gist.github.com/1d87422c8750573982a02fb7f86581a6>
- python38Packages.pushbullet <https://gist.github.com/3b9e97432cfb10c2c170884a02fbb9a4>
- python38Packages.pysnow <https://gist.github.com/d002a46331d85ee1e37262fd9b1f8270>
- python38Packages.python_magic <https://gist.github.com/7084650b2bdb75f6c8eb7ae9c81f791c>
- python38Packages.relatorio <https://gist.github.com/80217c54720befb7f1f0f41171964be0>
- trytond <https://gist.github.com/17d73fdd31c7988cc42d9fd3d9ef7c72> (python38Packages.trytond)
- python39Packages.alot <https://gist.github.com/e363752227e07d8906b8d65b94f7363b>
- python39Packages.beancount <https://gist.github.com/ca81d613ef9a4357f7509a4bbed53b58>
- python39Packages.beancount_docverif <https://gist.github.com/96ba16b87a11221ba7fa4155c2fc7598>
- python39Packages.django-versatileimagefield <https://gist.github.com/8235cfa3259757a55ace3dc15d6ed35d>
- python39Packages.pushbullet <https://gist.github.com/d907027dabe51e9b6fc19af518eeb7b3>
- python39Packages.python_magic <https://gist.github.com/d037ece29c6a56a41fd9d265e2d776f7>
- python39Packages.relatorio <https://gist.github.com/ac7fcc04da0aa93dedac7004d499bbac>
- python39Packages.trytond <https://gist.github.com/890bc3d5798cf5902d8c74896f2561b2>
- s3cmd <https://gist.github.com/1335a77a7a2b448fdf19b857dcb21c72>
- steck <https://gist.github.com/79e1b7603585570680a32a43c2e170e4>
- weechatScripts.weechat-matrix <https://gist.github.com/d76ec45a533846e8cff88915d1662c44>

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

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/python-modules/python-magic/default.nix:23:5:
```
   |
23 |     (substituteAll {
   |     ^
```
