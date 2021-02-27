From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.watchdog: fix flaky test on macOS
Date: Sat, 27 Feb 2021 19:22:13 +0000
Message-ID: <114580.c787122350@nixpkgs.nixlore.dev>
In-Reply-To: <114580@nixpkgs.nixlore.dev>
References: <114580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114580#issuecomment-787122350
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114580` at 83d3f74b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- archivy <https://gist.github.com/9ca36cf9790792d8421a37ffde204138>
- python37Packages.labelbox <https://gist.github.com/56a5bf41366e976685719fed046b9db1>
- python38Packages.labelbox <https://gist.github.com/fca0923dce02aee44ad0d96b128d0df3>

  74 packages built:

- aws-sam-cli <https://gist.github.com/25b590604826b464d38707e23fc4335c>
- coconut <https://gist.github.com/b7ed524341aff31065f44f68251929d0> (python38Packages.coconut)
- datasette <https://gist.github.com/b8a401470f27aacb500ccf0632e20eeb> (python38Packages.datasette)
- devpi-client <https://gist.github.com/9cc9c369a3612bc602dc536b3847c2c6>
- devpi-server <https://gist.github.com/d0b2da4fe602bae08ebb651d917d1144>
- hovercraft <https://gist.github.com/b94b1bcdf234ccf979c11097bda596f8>
- maestral <https://gist.github.com/bb522d1badd0ec99ff0a2f4f2bed6a8c> (python38Packages.maestral)
- maestral-gui <https://gist.github.com/c187f8727fb0a98d3a42717a00bac1c0>
- markdown-pp <https://gist.github.com/a537c472848db195022ea11c95866a8f>
- octoprint <https://gist.github.com/89f77345e15dd653e06f707612fa2611>
- pympress <https://gist.github.com/a7f2cb5e65818f12e74d8c7c65e0a049>
- python37Packages.Nikola <https://gist.github.com/32d2dc7d470dc648039198d232090f7c>
- python37Packages.coconut <https://gist.github.com/a8ef4c37351bc08399585faf49820e61>
- python37Packages.cornice <https://gist.github.com/81feadd12a52cbfeedf92c4634d78503>
- python37Packages.datasette <https://gist.github.com/cfe6bd318a30c8769d0d4ddaffb164d2>
- python37Packages.deform <https://gist.github.com/0beca710c52834fb7bfbbd5bde3046a3>
- python37Packages.easywatch <https://gist.github.com/97ef02a66849503b594878bf342cb16e>
- python37Packages.hupper <https://gist.github.com/34c5d8beab2080f561606416f46eac29>
- python37Packages.lektor <https://gist.github.com/0d16979804ef6ec1922955a2e8a594f5>
- python37Packages.maestral <https://gist.github.com/145528ade9d37532704a8d5adbd97adc>
- python37Packages.ndjson <https://gist.github.com/9f4df24cf39db46e8d3d953feede66b5>
- python37Packages.pypugjs <https://gist.github.com/18763bc4bed0d9ad971f0823f0d9e29c>
- python37Packages.pyramid <https://gist.github.com/81e1effb80822962a4b88447ca156f08>
- python37Packages.pyramid_beaker <https://gist.github.com/96f09a9714c7e927a75eb1842d1451cc>
- python37Packages.pyramid_chameleon <https://gist.github.com/676d248d2c2753820d3e46ec31e5978d>
- python37Packages.pyramid_exclog <https://gist.github.com/fa7b8c175aafa88f8ea1a36bfaff3e7a>
- python37Packages.pyramid_hawkauth <https://gist.github.com/80d88e3d0778f099d6c2facfaa6be4b4>
- python37Packages.pyramid_jinja2 <https://gist.github.com/d372281be321c1424af9f22e1959c78d>
- python37Packages.pyramid_mako <https://gist.github.com/efa4461423bddfc15cb54ee6814b4608>
- python37Packages.pyramid_multiauth <https://gist.github.com/0bcfe85dcb42bf9a31530440359c37ab>
- python37Packages.pytest-watch <https://gist.github.com/dd46052d6267920ccc75ab40bb56e286>
- python37Packages.spyder <https://gist.github.com/c82ca4b2b87169e53437d787e8ed493c>
- python37Packages.staticjinja <https://gist.github.com/4f64877f525978a74b51551dfaf43cc6>
- python37Packages.watchdog <https://gist.github.com/9735ec980354809d7ba7e912b9aba356>
- python38Packages.Nikola <https://gist.github.com/cf82ec4d345fecd80d4db40e69956d5d>
- python38Packages.cornice <https://gist.github.com/ffa1b05bc03c463d4c4d7780e9fffee4>
- python38Packages.deform <https://gist.github.com/c784e9a7b4410361d22d63ad91008d24>
- python38Packages.easywatch <https://gist.github.com/2ed320cc1721c425acf6df30af02b066>
- python38Packages.hupper <https://gist.github.com/624b8db40486b96e619f665196057d11>
- python38Packages.lektor <https://gist.github.com/e6ea7b2ca25890a0ba0c2ff50a1ac2f9>
- python38Packages.ndjson <https://gist.github.com/4be516c83e1c0e5aec8c5f9292a06f88>
- python38Packages.pypugjs <https://gist.github.com/f3eb6e7a4e6ce3fdf1726647f1931a21>
- python38Packages.pyramid <https://gist.github.com/da3f64465aaf8ed05c7d9e623083deec>
- python38Packages.pyramid_beaker <https://gist.github.com/828f8b8d85bca4de4202adce0f4d3065>
- python38Packages.pyramid_chameleon <https://gist.github.com/f8c003f77cd6a05d2dd779332797454f>
- python38Packages.pyramid_exclog <https://gist.github.com/0e7ec95d35736136380de1821353cd44>
- python38Packages.pyramid_hawkauth <https://gist.github.com/473d96657c404fde2b76d624ab74187b>
- python38Packages.pyramid_jinja2 <https://gist.github.com/d76aca8ff2ca673d825837678af30537>
- python38Packages.pyramid_mako <https://gist.github.com/64d4bf3e58ddac10f84090b89745c326>
- python38Packages.pyramid_multiauth <https://gist.github.com/a354c4cbc08af3e388f18880efb9368e>
- python38Packages.pytest-watch <https://gist.github.com/811338c8fae81ffb96032b1bf1811c53>
- spyder <https://gist.github.com/88e4ec3e91c9f1b3940b7177d2861ecb> (python38Packages.spyder)
- staticjinja <https://gist.github.com/2661b1b1412a1bacadd6acf601567959> (python38Packages.staticjinja)
- python38Packages.watchdog <https://gist.github.com/726b479073d8367c22348ae8fa5759c0>
- python39Packages.Nikola <https://gist.github.com/6d3f56d8aac5c212eacca152fb315920>
- python39Packages.coconut <https://gist.github.com/7e735c9db5e51ed2147bda1b394a7fb8>
- python39Packages.cornice <https://gist.github.com/a6a65e24df701f1f8734ea00642bfbda>
- python39Packages.deform <https://gist.github.com/4ebfaaa83bf28ee63478df621fae8218>
- python39Packages.easywatch <https://gist.github.com/2d7be388d7545156bece5ff3b2304f7d>
- python39Packages.hupper <https://gist.github.com/a02892a79646c4016422b38e6afbdb71>
- python39Packages.lektor <https://gist.github.com/6eb5f43593769367fb4d045a9b91402f>
- python39Packages.pypugjs <https://gist.github.com/943d024b53ab0e0a76a55c1227d586c6>
- python39Packages.pyramid <https://gist.github.com/1b908ecb8dca24fea73f823aa81d24e7>
- python39Packages.pyramid_beaker <https://gist.github.com/feb2fa3f42ae09272a0a9b9a4f073b70>
- python39Packages.pyramid_chameleon <https://gist.github.com/f2644473a5e9a08bfdccf427f821217b>
- python39Packages.pyramid_exclog <https://gist.github.com/0f71c44589ecb3a511b4a89eb3b678f6>
- python39Packages.pyramid_hawkauth <https://gist.github.com/81d10aa05c6d1f8bbbcca132b055aa6d>
- python39Packages.pyramid_jinja2 <https://gist.github.com/21039212ad1be7d8a2740892577970bd>
- python39Packages.pyramid_mako <https://gist.github.com/31d5000e971569e7db2ae35dddb96530>
- python39Packages.pyramid_multiauth <https://gist.github.com/61ce372ffbbbc5793587c934b37ca040>
- python39Packages.pytest-watch <https://gist.github.com/68fdd14a48d11c2e7c713dafa642f7b3>
- python39Packages.watchdog <https://gist.github.com/7111a562467532b896941647e9f00c5d>
- streamlit <https://gist.github.com/398dbfd0ed6d0f3e8731b5eddc1fff19>
- topydo <https://gist.github.com/9c13c014a79fa603f317275bb9a3187d>

--------

Result of `nixpkgs-review pr 114580` at 83d3f74b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python37Packages.labelbox <https://gist.github.com/ecb4c2d6c48a32aeb7db61f4b63ebbbf>
- python38Packages.labelbox <https://gist.github.com/f06cf9e726063358d7e27be9658075b3>
- streamlit

  80 packages built:

- archivy <https://gist.github.com/d6308ebc147af2a15805ffca7518f916>
- aws-sam-cli <https://gist.github.com/31654309cfd83492d35688adce32635c>
- buildbot <https://gist.github.com/4c078f9ddbd43292189da2a92851c8ff> (python38Packages.buildbot)
- buildbot-full <https://gist.github.com/be0e47762064aacf65bc93441f9d3c7e> (python38Packages.buildbot-full)
- buildbot-ui <https://gist.github.com/4bf767554fe06cc1a28c580e448c57bb> (python38Packages.buildbot-ui)
- coconut <https://gist.github.com/e4b3fa0e9a53a96c503e4b718f3e3231> (python38Packages.coconut)
- datasette <https://gist.github.com/fc7f351d9a1cad02222ecd0a7aca81b5> (python38Packages.datasette)
- devpi-client <https://gist.github.com/a74bf2b723e4e569314bb42dafa56678>
- devpi-server <https://gist.github.com/aad020d3d05f5fe6a90ac8e16fbbe486>
- hovercraft <https://gist.github.com/9f3c9ebb0a4af01749a2339686c54772>
- maestral <https://gist.github.com/71047bb09a8a375e0752b59e91b41a6d> (python38Packages.maestral)
- maestral-gui <https://gist.github.com/9b177c8ee2a9ca6874c3185da2147821>
- markdown-pp <https://gist.github.com/b9a4819004032f872410a4b779f37c5b>
- octoprint <https://gist.github.com/95686738d4678b20c84e5f87b8707e55>
- pympress <https://gist.github.com/f21a675f5c469acdcaf12f9c223e3a7d>
- python37Packages.Nikola <https://gist.github.com/de14ba5496fd615b3f17a26d6c5ab4ed>
- python37Packages.buildbot <https://gist.github.com/89da1ca451bc6f17b980719f5b5cc73a>
- python37Packages.buildbot-full <https://gist.github.com/f73bdb9693b239f9adf54743371d0b4b>
- python37Packages.buildbot-ui <https://gist.github.com/26c56152793bcdb637deb37d162082cf>
- python37Packages.coconut <https://gist.github.com/681919b4e5a08e9fea2fa4dd0134e53c>
- python37Packages.cornice <https://gist.github.com/03d4689956a70c8b9f264090d9990a32>
- python37Packages.datasette <https://gist.github.com/9c6ecd1ad8cc0b60d2ebad2560dcc7c6>
- python37Packages.deform <https://gist.github.com/0fcc3e627228f289c42abed8e70fc8aa>
- python37Packages.easywatch <https://gist.github.com/e7b3e757bad6d21b8dc5ce2ab6a58727>
- python37Packages.hupper <https://gist.github.com/1108f4a1e5ca4a8327466e0cf6f4e574>
- python37Packages.lektor <https://gist.github.com/5f7a1606794b1d743caa9e21203f9fe0>
- python37Packages.maestral <https://gist.github.com/57f3d57d3850ad3007408fc6321d4dc2>
- python37Packages.ndjson <https://gist.github.com/05e4476060140b7d8c643cf3ed4b1dfb>
- python37Packages.pypugjs <https://gist.github.com/746403717c0f27d458bfeeee689a2303>
- python37Packages.pyramid <https://gist.github.com/2d24ce3209272537e83bcfbfe30caa94>
- python37Packages.pyramid_beaker <https://gist.github.com/e0146082a835203b8fa7823fd5b01c89>
- python37Packages.pyramid_chameleon <https://gist.github.com/e913620ad4e961ae4af3b954448cd9be>
- python37Packages.pyramid_exclog <https://gist.github.com/b930cb2e2a5f44f2923e05c2c37e4f99>
- python37Packages.pyramid_hawkauth <https://gist.github.com/f8de783069dd3b2f2441706324bccc1e>
- python37Packages.pyramid_jinja2 <https://gist.github.com/3bb9798e9d9074772704223386505453>
- python37Packages.pyramid_mako <https://gist.github.com/31a77556af652d638708790df926deed>
- python37Packages.pyramid_multiauth <https://gist.github.com/777e5640162bd26017dee67863cc4c88>
- python37Packages.pytest-watch <https://gist.github.com/82af56643fd1630ff42c814b3f19a395>
- python37Packages.spyder <https://gist.github.com/0ffb3627c19d3cb2c2039691cca5f8e5>
- python37Packages.staticjinja <https://gist.github.com/abd5b9b207a4dd5245dc2cdd21c2a18a>
- python37Packages.watchdog <https://gist.github.com/5895d4d1de3348907e4653c3792d63d4>
- python38Packages.Nikola <https://gist.github.com/095f99490540083136c70740b8d9b07e>
- python38Packages.cornice <https://gist.github.com/314bd6360dbc7e3d271655287d00f471>
- python38Packages.deform <https://gist.github.com/70e5c1387aad3b11dc6a7c056694f076>
- python38Packages.easywatch <https://gist.github.com/c4dd49d21d6e5da188227224ce256b6e>
- python38Packages.hupper <https://gist.github.com/2e5881472d77b988489ca12045ffd52c>
- python38Packages.lektor <https://gist.github.com/6ad7862c03691e08a71b0f3bd2c62719>
- python38Packages.ndjson <https://gist.github.com/b51749ebfebab68b0cdb361643869290>
- python38Packages.pypugjs <https://gist.github.com/6f1542871a2d9b89e45e485532eb1766>
- python38Packages.pyramid <https://gist.github.com/ae095012ac6717c6a20500b6e2739bfc>
- python38Packages.pyramid_beaker <https://gist.github.com/55126bac67d9c866451c43dd44b6a611>
- python38Packages.pyramid_chameleon <https://gist.github.com/7ca2bd782d838ccf883edaec12fd3842>
- python38Packages.pyramid_exclog <https://gist.github.com/f58115be3ba7be5995eb832d4f670ce6>
- python38Packages.pyramid_hawkauth <https://gist.github.com/f10e81e1c222bece822af0e4eeefdfd1>
- python38Packages.pyramid_jinja2 <https://gist.github.com/8d590a4e6f6db84e4dd57b1d14e0109e>
- python38Packages.pyramid_mako <https://gist.github.com/45ccd6e16b75945430af66bdc1952fdd>
- python38Packages.pyramid_multiauth <https://gist.github.com/2ed03002235c2174bca991167e4ceeb5>
- python38Packages.pytest-watch <https://gist.github.com/b23f281ad231fdc455b7b64876b5e997>
- spyder <https://gist.github.com/3d99faf504f11fea64b2e8e3b8f6bdcf> (python38Packages.spyder)
- staticjinja <https://gist.github.com/348a0db98eebcef8bbf32e994a0fde56> (python38Packages.staticjinja)
- python38Packages.watchdog <https://gist.github.com/43728587396d8d92fa1a7ec08d021640>
- python39Packages.Nikola <https://gist.github.com/c642c2d5528eb85b3864a7eb4ab5a5e0>
- python39Packages.coconut <https://gist.github.com/71c70e02e9283d3efb8ad99830492234>
- python39Packages.cornice <https://gist.github.com/b2e77199f1d1145145921c02aac710db>
- python39Packages.deform <https://gist.github.com/bc3941c2d0ee70c252467f650f0364ba>
- python39Packages.easywatch <https://gist.github.com/c6d35b5a0447ff7b18a43e753ad880b0>
- python39Packages.hupper <https://gist.github.com/235da814c8746ca3cdab7d46b850cbb5>
- python39Packages.lektor <https://gist.github.com/529bcd5fac209bc9247d19be6acf0d51>
- python39Packages.pypugjs <https://gist.github.com/b0b2c3848341a561ced29deabac5bfa9>
- python39Packages.pyramid <https://gist.github.com/88cce59555027ddc07f66993cdbc33d0>
- python39Packages.pyramid_beaker <https://gist.github.com/16008eae640a208d34339a3990fb458a>
- python39Packages.pyramid_chameleon <https://gist.github.com/430bb2ffc5c985276f2514860db0fec9>
- python39Packages.pyramid_exclog <https://gist.github.com/1835a8abbef5edfb8926f14aa8fb713b>
- python39Packages.pyramid_hawkauth <https://gist.github.com/92873aa9ad195b8b2966a1b8b6c468f5>
- python39Packages.pyramid_jinja2 <https://gist.github.com/e7680711075cdbff671e14471d98c29e>
- python39Packages.pyramid_mako <https://gist.github.com/a4edf49e4341711a9542aafc63f3993b>
- python39Packages.pyramid_multiauth <https://gist.github.com/791e8936163bdf5acda2f26c1ff80ad4>
- python39Packages.pytest-watch <https://gist.github.com/7bd07fafa5abeaedd2bbae2a8bb2c21e>
- python39Packages.watchdog
- topydo
