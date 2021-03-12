From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.packaging: Fix cross compilation
Date: Fri, 12 Mar 2021 15:19:15 +0000
Message-ID: <116059.c797556607@nixpkgs.nixlore.dev>
In-Reply-To: <116059@nixpkgs.nixlore.dev>
References: <116059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116059#issuecomment-797556607
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116059` at aea10825 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  657 packages marked as broken and skipped:

- adobe-reader
- agdaPackages.iowa-stdlib
- aldor
- aliceml
- amule
- amuleDaemon
- amuleGui
- aqemu
- atom-beta
- autotrace
- ...

  18060 packages skipped due to time constraints:

- AusweisApp2
- EBTKS
- EmptyEpsilon
- Fabric
- Literate
- MIDIVisualizer
- OSCAR
- R
- SDL
- SDL2
- ...

  138 packages built successfully:

- asciidoctor <https://gist.github.com/770db9543f06ed5660fb49678e76c7e1>
- at-spi2-atk <https://gist.github.com/95e92edeb7af239c6e40f6d618d8ee27>
- at-spi2-core <https://gist.github.com/1e58b407a49797263ab9d1f667512427>
- atk <https://gist.github.com/698bec26a2b07cbb5e6cc6cfb1b2f67d> (gnome2.atk ,gnome3.atk)
- cairo <https://gist.github.com/4cd3498369194cabb78ae6154b3f26a6> (gnome2.cairo)
- epoxy <https://gist.github.com/44ce7a5440296e56c85326d5a6abd881>
- gdk-pixbuf <https://gist.github.com/9810a7147f17ca6bd6ef556c1cfed3dd>
- gobject-introspection <https://gist.github.com/f181f426498c4721fa19e5b942b9463a> (gnome3.gobject-introspection)
- gsettings-desktop-schemas <https://gist.github.com/75209d6abb92102f3a219feaff95e422> (gnome3.gsettings-desktop-schemas)
- harfbuzz <https://gist.github.com/c9ae9285e6e8978ad7a6f5d246f4aa10>
- json-glib <https://gist.github.com/2e2319371075ae415af12f9766536aed>
- libGL
- libass <https://gist.github.com/8a9f9a15b2ad05e10205fbaa887d8e26>
- libgudev <https://gist.github.com/a695d344c9947d143e601c86f73917b0>
- libinput <https://gist.github.com/d7f23561095a5e2ee136d5df0bbf124e>
- libnotify <https://gist.github.com/53539b44bbc44798e05de118d06bdc37>
- libqrtr-glib <https://gist.github.com/b45e15aa124c0974e52108453574e431>
- libsoup <https://gist.github.com/00094020580b680c43509a99d12b4896>
- libva <https://gist.github.com/7586f1f1a1178491b8bdb8370c936ee8>
- libwacom <https://gist.github.com/5b60c45864486f566edd841844bfc3f2>
- mesa <https://gist.github.com/f1d422491a2ff86061a1d3057290c5f1>
- pango <https://gist.github.com/1d6cd08ab34dada0494826748645682e>
- python38Packages.Babel <https://gist.github.com/15dbccf56622ff123e3bb173eb69e799>
- python38Packages.Mako <https://gist.github.com/cd7fe394c407f87258fe5a3ddc03e12c>
- python38Packages.apipkg <https://gist.github.com/1f30921d7e01a8b5b6f2c2a7f5dc6595>
- python38Packages.astor <https://gist.github.com/996df9d20c9ca8733fcc497659131fd8>
- python38Packages.async_generator <https://gist.github.com/f3fa65808040c690497a8c2b78e5572e>
- python38Packages.backcall <https://gist.github.com/87f19dbd2fb8b14dc5295979ce3496f8>
- python38Packages.beautifulsoup4 <https://gist.github.com/fbcc8152abcf5a7980cab7c89f25e5dd>
- python38Packages.bleach <https://gist.github.com/3f5f2086336e020cec0c38f42408cb01>
- python38Packages.blinker <https://gist.github.com/5136e6328f3862394927579dd909bc8a>
- python38Packages.brotli <https://gist.github.com/2c480229d782298a54a197daf69e1ea3>
- python38Packages.cachy <https://gist.github.com/0146e6038f3b2e91e522cfd8e1dbf2a4>
- python38Packages.cleo <https://gist.github.com/38be415037fcdd5860a56b06610254e1>
- python38Packages.click <https://gist.github.com/3fc81b13cea387b4c79faafe0041a9f4>
- python38Packages.clikit <https://gist.github.com/b4b20c657db4311eef3c3d3f1f27542d>
- python38Packages.cloudpickle <https://gist.github.com/32d52a970eb9d8ab97be4c02b5a1d5a3>
- python38Packages.entrypoints <https://gist.github.com/31d99999d35bc0fbd68302c8f35b789e>
- python38Packages.et_xmlfile <https://gist.github.com/6b25be8c29b15cf29b5fc8faaf554c1d>
- python38Packages.execnet <https://gist.github.com/dd89af498ed46a8cc02f55f070dd7dda>
- python38Packages.flake8 <https://gist.github.com/6c1da9b4c9f389ca1d8dcb17635ab294>
- python38Packages.flaky <https://gist.github.com/b6d5dafd0db8ffbbba16ddc6d83a0810>
- python38Packages.freezegun <https://gist.github.com/92ac1a791e411331c54187b24e50e830>
- python38Packages.gunicorn <https://gist.github.com/7dfde7fc6c371d20bd2fcc2d7d1c3a0a>
- python38Packages.html5lib <https://gist.github.com/73761f5f28284512af4d4098dde8c39b>
- python38Packages.intreehooks <https://gist.github.com/96eca0ee17b3295b1799e793bc6498d7>
- python38Packages.iso8601 <https://gist.github.com/9fd1f2a52c0fc41f0e03236a2acd7fb6>
- python38Packages.jdcal <https://gist.github.com/4dd453fead84faf1d18c3155098b6bdd>
- python38Packages.jinja2 <https://gist.github.com/52eaa9058d0beee886379bf56171efaf>
- python38Packages.libevdev <https://gist.github.com/087d3679ca5955d93327d5a911de1c07>
- python38Packages.mccabe <https://gist.github.com/6acf92bf8ff6d072d969216303528f56>
- python38Packages.msgpack <https://gist.github.com/ed0518c2440a43adb5d7ef2266e59a9f>
- python38Packages.multidict <https://gist.github.com/d0e614700ad08f0f9754830a60141557>
- python38Packages.munkres <https://gist.github.com/b78aa9fc610fe64a53376d5150fa54c6>
- python38Packages.openpyxl <https://gist.github.com/e08217ffacc3038f92f6d567cc95d7c9>
- python38Packages.packaging <https://gist.github.com/2aa7cb810f6dbfff9910584e56c2bb28>
- python38Packages.pastel <https://gist.github.com/587fa6cf2a495f17deaec3425db28124>
- python38Packages.pathpy <https://gist.github.com/bddd2db1e2a912d8807f18f695ccbb60>
- python38Packages.pep517 <https://gist.github.com/a47ea9eb2fc8c5560d9bc90979b86c7a>
- python38Packages.pickleshare <https://gist.github.com/3206d76d214d2378fdd81007afabaa65>
- python38Packages.psutil <https://gist.github.com/c20ac70974511f7e3f9eafaafc54e25e>
- python38Packages.py-cpuinfo <https://gist.github.com/35e4d624ef6c32a30b9a17ca8f1dd5cf>
- python38Packages.pyasn1-modules <https://gist.github.com/adc2a175ffd79a2b00459fbb54e77f74>
- python38Packages.pycairo <https://gist.github.com/796a336f85ebfdcfce5ef2771755ec0d>
- python38Packages.pydocstyle <https://gist.github.com/669db66a138e4436d7ea1829cf3d1658>
- python38Packages.pygobject3 <https://gist.github.com/d559e9701b287dd69e95b5e079ac3588>
- python38Packages.pylama <https://gist.github.com/9748aa9d51c9b5402c6a4a7ffb5df6ee>
- python38Packages.pytest <https://gist.github.com/e3254931caffd763219d54f2907be7f7> (python38Packages.pytest_6)
- python38Packages.pytest-asyncio <https://gist.github.com/ffc9d460d377c7367f5e7995f182a0c4>
- python38Packages.pytest-benchmark <https://gist.github.com/c0f56866e19b4a4b21479ea243e02859>
- python38Packages.pytestcov <https://gist.github.com/0256cbdfc61cc577d6ebc3da66646985> (python38Packages.pytest-cov)
- python38Packages.pytest-expect <https://gist.github.com/622586e5da89339dc9a295f1e761fa00>
- python38Packages.pytest-flake8 <https://gist.github.com/a999add9b95a55c10d1875d5471cbe38>
- python38Packages.pytest-forked <https://gist.github.com/9034e2f58383ab08867078e6b3b3c95b>
- python38Packages.pytest-freezegun <https://gist.github.com/a847124b01a5bac9a84de0c9759f1cc7>
- python38Packages.pytest-mock <https://gist.github.com/8af69aad8d2fa8297167f758e5e08a57>
- python38Packages.pytestrunner <https://gist.github.com/1ebf9a5f110947b9629d1c9851f2eb30> (python38Packages.pytest-runner)
- python38Packages.pytest-subtests <https://gist.github.com/fe1ee07d6ca055cf5b553cdb18a98182>
- python38Packages.pytest-timeout <https://gist.github.com/f117885ccf5db9b93c432e979e88eebc>
- python38Packages.pytest-xdist <https://gist.github.com/2c1eec99510653f3567b27ab90099458> (python38Packages.pytest_xdist)
- python38Packages.pytestCheckHook
- python38Packages.pytest_4 <https://gist.github.com/ff7af83568487ab8421782b54fb31bed>
- python38Packages.pytoml <https://gist.github.com/91f5849a456ea70a6818f5077f5245ec>
- python38Packages.send2trash <https://gist.github.com/2e206f460070085a6cd4644ecbf99856>
- python38Packages.simplejson <https://gist.github.com/c4d7d73acfb4957445916311df417c63>
- python38Packages.sqlparse <https://gist.github.com/e63b0bee5c4d60692b4dbe3143cdd3c9>
- python38Packages.text-unidecode <https://gist.github.com/ddc9fda8b1375711373605256acafbe2>
- python38Packages.traitlets <https://gist.github.com/f539ba30783dbd0f98ace65777e52a40>
- python38Packages.webencodings <https://gist.github.com/eee3563c99e29aeb2eee6ee6de3a9eb7>
- python38Packages.whoosh <https://gist.github.com/f61d5de072dd31d24a28f9ea28c458b7>
- python38Packages.xlrd <https://gist.github.com/20a1fbcbe40f91aa866ffc875b0d3129>
- python38Packages.yarl <https://gist.github.com/4a8b009d3138403d6d7b73fc8f086c7d>
- python39Packages.Babel <https://gist.github.com/5917ef0cca5c9d41a727dd9043afcb69>
- python39Packages.apipkg <https://gist.github.com/5c558a2a2581f340fc304b692d05d829>
- python39Packages.astor <https://gist.github.com/802e2a946dd4f5bf05abfc592f6ddee7>
- python39Packages.astroid <https://gist.github.com/899081e8eacc8599ed4a1e785a423e46>
- python39Packages.async_generator <https://gist.github.com/b1bc22a1db94f9657dc6aa19574c6a2d>
- python39Packages.backcall <https://gist.github.com/2fef385fbe4eb1414db7c518b8728972>
- python39Packages.blinker <https://gist.github.com/f303716b8c7e59d7af1690ab7c8f7754>
- python39Packages.click <https://gist.github.com/d93d0bf1a4dd1c8a9c89a706dc5089b7>
- python39Packages.entrypoints <https://gist.github.com/f4872bb3c08023b760a9850af02b243a>
- python39Packages.execnet <https://gist.github.com/a37217d0e44fcadfb1570f3b5fc5fb23>
- python39Packages.flake8 <https://gist.github.com/ad780cdfd7498fc8e8128dd21a0ddf93>
- python39Packages.flaky <https://gist.github.com/b2be2e48d995e4664a7d810203db6051>
- python39Packages.freezegun <https://gist.github.com/79f95c8f8558bca8baacddb5858cfd43>
- python39Packages.gunicorn <https://gist.github.com/29e572d3ed9247f0fdbf5de329a5adda>
- python39Packages.intreehooks <https://gist.github.com/8f427b6878eb135fba0a3897597f3d70>
- python39Packages.iso8601 <https://gist.github.com/6582ec90bf5a8ca39a283c3d28053651>
- python39Packages.jdcal <https://gist.github.com/3000b80c096f0ce6e4e3f3671d6ad4bf>
- python39Packages.jinja2 <https://gist.github.com/a041a5cfb5b6dd8d416b03691cdbc52d>
- python39Packages.mccabe <https://gist.github.com/989a173fb77d7c2a74832a40d2941fde>
- python39Packages.multidict <https://gist.github.com/f55883e81423c239b3bcd7d8c7cb0e5a>
- python39Packages.packaging <https://gist.github.com/dac38d55893ea8fde2d71b5edf0fa0f6>
- python39Packages.pep517 <https://gist.github.com/35fdba6b5da6f4f7677f903716523cc1>
- python39Packages.psutil <https://gist.github.com/a403cdd2ce7268227e459c4af84ff52d>
- python39Packages.pyasn1-modules <https://gist.github.com/f2e646502bd216f05ad4cd79d9a59ebd>
- python39Packages.pydocstyle <https://gist.github.com/05a810194043f618fc32c22a634bcf84>
- python39Packages.pylama <https://gist.github.com/e9c85b5e21089ecb741050f64be29476>
- python39Packages.pytest <https://gist.github.com/a036343d038c8d37c831f1cdf49ee1b0> (python39Packages.pytest_6)
- python39Packages.pytest-asyncio <https://gist.github.com/e342d0f2a7335eaa24fc530ecc57a6c3>
- python39Packages.pytestcov <https://gist.github.com/048160d63a5181b4a2262c7ddf98e0c3> (python39Packages.pytest-cov)
- python39Packages.pytest-expect <https://gist.github.com/87a0a55bef2af948800b02ba8ed22205>
- python39Packages.pytest-flake8 <https://gist.github.com/90190af2b0152ced328fe77a395f7149>
- python39Packages.pytest-forked <https://gist.github.com/7014d0045647b7d26d588782c1320314>
- python39Packages.pytest-freezegun <https://gist.github.com/69d27b73ef698866c56bb8aaa9791254>
- python39Packages.pytest-mock <https://gist.github.com/4d1a5f026647d9c003be95934e98a366>
- python39Packages.pytestrunner <https://gist.github.com/2aa624032a16bde59c9e94430d26b7f7> (python39Packages.pytest-runner)
- python39Packages.pytest-subtests <https://gist.github.com/d02f9299c64627c2f0e405488dc6fd8b>
- python39Packages.pytest-timeout <https://gist.github.com/9987906ed8d1f6c3cb93433949e3c8d6>
- python39Packages.pytestCheckHook
- python39Packages.pytoml <https://gist.github.com/81c1852c792a46f884650ac4f3b2a733>
- python39Packages.send2trash <https://gist.github.com/599bb223817f6898e958a27119a495b8>
- python39Packages.simplejson <https://gist.github.com/5838269e19c50e5b9f38f22e4d673a48>
- python39Packages.sqlparse <https://gist.github.com/704d739b18467185c9ca51508cadab9e>
- python39Packages.text-unidecode <https://gist.github.com/4ee26e6a2f41f884a59d2456a3ba5869>
- python39Packages.webencodings <https://gist.github.com/96d2b1268ca5bb9158d6945b1acee9f7>
- python39Packages.yarl <https://gist.github.com/1e3e2714b049f1b48de1cd9e26e75722>
- tracker <https://gist.github.com/c357009f2994823d9bacf82b9e533ccb>

--------

Result of `nixpkgs-review pr 116059` at aea10825 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  795 packages marked as broken and skipped:

- Literate
- agdaPackages.iowa-stdlib
- aldor
- ams-lv2
- amule
- amuleDaemon
- amuleGui
- apfelgrid
- applgrid
- aqemu
- ...

  16328 packages skipped due to time constraints:

- AusweisApp2
- EBTKS
- EmptyEpsilon
- Fabric
- MIDIVisualizer
- R
- SDL
- SDL2
- SDL2_gfx
- SDL2_image
- ...

  120 packages built successfully:

- asciidoctor <https://gist.github.com/3e0285fd019f7f15be0b043232b006b9>
- atk <https://gist.github.com/e313b967f802c72dc59f9e92094b263f> (gnome2.atk ,gnome3.atk)
- cairo <https://gist.github.com/91f724483f2b72e7c63ffe986a07943e> (gnome2.cairo)
- epoxy <https://gist.github.com/2ed9f19e47c5569303e9ef38c5613f87>
- gdk-pixbuf <https://gist.github.com/6ee3ef81d63f2e40e137ccabf677726a>
- gobject-introspection <https://gist.github.com/0ebcfcfa5e17de95b81e1566d9c31145> (gnome3.gobject-introspection)
- harfbuzz <https://gist.github.com/6fa5685199b49225dffdc6395910c6fd>
- json-glib <https://gist.github.com/f6282ba8d391ba74e83603fe782e7fd1>
- libnotify <https://gist.github.com/4df90e2b099426282f4d1041b0f4f574>
- libqrtr-glib <https://gist.github.com/8fc0ce74e217c7b9365aa5a50c71d046>
- libsoup <https://gist.github.com/267bea17bbbe283f75beb06162efad3a>
- libva <https://gist.github.com/88e2cfccad3b2e2b83af514212d12a06>
- mesa <https://gist.github.com/e2cd9229f54899bbbe23e402c3203a02>
- pango <https://gist.github.com/3be607ca193afa1be2dde9346ca13510>
- python38Packages.Babel <https://gist.github.com/f5745486d7d2ef84efb13f250779028c>
- python38Packages.Mako <https://gist.github.com/ac37c958835a6421af8ff40dbca5829d>
- python38Packages.apipkg <https://gist.github.com/075ad141882116f72c7c0e01511254ee>
- python38Packages.astor <https://gist.github.com/e7837700e68d129be6fc8385be012e70>
- python38Packages.async_generator <https://gist.github.com/d9b0487db6901086367dc847cb28dd96>
- python38Packages.backcall <https://gist.github.com/a027c80c2baba716583c36d72580891f>
- python38Packages.blinker <https://gist.github.com/f41758c4897ba6d8f2131209a7fc077a>
- python38Packages.brotli <https://gist.github.com/3ee29293c39220add66af43efdabfeb1>
- python38Packages.cleo <https://gist.github.com/6543ca423962c151fd7bab1840123701>
- python38Packages.click <https://gist.github.com/4f674e5cf4c3d277178756718e6c3b84>
- python38Packages.clikit <https://gist.github.com/390421e52dc261b267865c7cdd66e589>
- python38Packages.cloudpickle <https://gist.github.com/a2c38c0654f9be0fc0fd1aede936b1b0>
- python38Packages.entrypoints <https://gist.github.com/0713ea372a4015c990133042c77062fc>
- python38Packages.et_xmlfile <https://gist.github.com/399b78cacd77a8ace5e9c7a2ca260cd9>
- python38Packages.execnet <https://gist.github.com/348ad1a24203c218243618d66f6a9768>
- python38Packages.flake8 <https://gist.github.com/50f7c36b944bbcc108b6a07ce747b71c>
- python38Packages.flaky <https://gist.github.com/92ab87e8f551c73acebaae64fdeba1f1>
- python38Packages.freezegun <https://gist.github.com/1086d1866169f74e6e3c09f4e634c9a5>
- python38Packages.gunicorn <https://gist.github.com/932d88cbd18c62e6b8a4a60fb777d9ae>
- python38Packages.html5lib <https://gist.github.com/f626a95825b13927aa9a037ba4d18b08>
- python38Packages.intreehooks <https://gist.github.com/b658ebd8c2b787862dc5f0ea3c998c43>
- python38Packages.iso8601 <https://gist.github.com/b35494e217c376c5de8b744c37e4473a>
- python38Packages.jdcal <https://gist.github.com/1fae7f66d138b4070478106882a0927d>
- python38Packages.jinja2 <https://gist.github.com/f0d47f71571e5ceffce693b844e1ddfc>
- python38Packages.libevdev <https://gist.github.com/4d9012e903febb7218a7eac9ff3981e0>
- python38Packages.mccabe <https://gist.github.com/186fe49ab62826fd61aec2b5a47b26f6>
- python38Packages.multidict <https://gist.github.com/b413b4d153aa465df5fbcfb56d1d66bf>
- python38Packages.munkres <https://gist.github.com/ec398ced950add7cb623c85d5d07c034>
- python38Packages.packaging <https://gist.github.com/6fe2a96057df8d21554c6d96d4bcc36e>
- python38Packages.pastel <https://gist.github.com/1aa83cfc3594ee4755174e10208cbfdd>
- python38Packages.pathpy <https://gist.github.com/df2568bfaf56f5bc5a11841e6bbece6f>
- python38Packages.pep517 <https://gist.github.com/de9731c5bab2b242211abe05d60c6ae9>
- python38Packages.pickleshare <https://gist.github.com/c6919db6e55c95a89b84a64ac1d3b278>
- python38Packages.py-cpuinfo <https://gist.github.com/8905663af437a99eaa5019b048f35457>
- python38Packages.pyasn1-modules <https://gist.github.com/a3874dff6ae77109b6acf71141a9634f>
- python38Packages.pycairo <https://gist.github.com/e9a694932dc90ceb67b809a2a239f690>
- python38Packages.pydocstyle <https://gist.github.com/e863f1180fa78ae9e84e62f918146e5e>
- python38Packages.pygobject3 <https://gist.github.com/e163182c83bfb18622c9ec66b04d7cc7>
- python38Packages.pylama <https://gist.github.com/da3b8fd4501bfefaf5584b00a5b6f789>
- python38Packages.pytest <https://gist.github.com/30776a3b69c47e5322472f75691ace88> (python38Packages.pytest_6)
- python38Packages.pytest-asyncio <https://gist.github.com/1f3663b02b42c43a4fe2c570b4e2c711>
- python38Packages.pytest-benchmark <https://gist.github.com/043748115e3548e8b653e68a94cc8e28>
- python38Packages.pytestcov <https://gist.github.com/9a90a3173564d9387a725ee216c8cd8e> (python38Packages.pytest-cov)
- python38Packages.pytest-expect <https://gist.github.com/17831d5b66fa187789dab70bafafed3a>
- python38Packages.pytest-flake8 <https://gist.github.com/6964cbc02e14e64cbf6e48ff7079cfbd>
- python38Packages.pytest-forked <https://gist.github.com/f313aabc3a9817a1e7757a0cf5c39a1d>
- python38Packages.pytest-freezegun <https://gist.github.com/cdb5545426f21063536b82b19599aa8f>
- python38Packages.pytest-mock <https://gist.github.com/c10f9dbb34af49807009ab06c23458b8>
- python38Packages.pytestrunner <https://gist.github.com/ce068592cd0902cb33fb79aad18b6944> (python38Packages.pytest-runner)
- python38Packages.pytest-subtests <https://gist.github.com/91c0d5c62e5b49eba9af8edf457f05d0>
- python38Packages.pytest-timeout <https://gist.github.com/2123c547be713c05c3bfd9c35245e93c>
- python38Packages.pytest-xdist <https://gist.github.com/66fd596ea670c99cb58e863da05a11bd> (python38Packages.pytest_xdist)
- python38Packages.pytest_4 <https://gist.github.com/faf3b3ac0fde47d2c51b55623b96fc2a>
- python38Packages.pytoml <https://gist.github.com/f7cbb52f1ac8d9dbbba08febda1a9896>
- python38Packages.send2trash <https://gist.github.com/576c92288dbeb3671e456fce9a1d7c3d>
- python38Packages.simplejson <https://gist.github.com/a749f076c367e39afd8bb5c4b6920e4b>
- python38Packages.sqlparse <https://gist.github.com/26f86f2011953222ce6101d5540c3418>
- python38Packages.text-unidecode <https://gist.github.com/2fc4c5850a198787c91d6d05e23bbfba>
- python38Packages.webencodings <https://gist.github.com/cf8bec3a73b8f51427935fdf0dfd30d8>
- python38Packages.whoosh <https://gist.github.com/56d06413426bcf0d4e5ba9e1e6ccf957>
- python38Packages.yarl <https://gist.github.com/4f1163caf58a7cc84be742d79dfbe6a5>
- python39Packages.Babel <https://gist.github.com/5d9883e9033c05eb625386ec741a99bd>
- python39Packages.apipkg <https://gist.github.com/1481c26fda23f8315c41291e7ed95a47>
- python39Packages.astor <https://gist.github.com/f2f321b4503122068bce5b0a220d77d7>
- python39Packages.astroid <https://gist.github.com/e495bb6f1b9f45990468f4a33a70b569>
- python39Packages.async_generator <https://gist.github.com/a118ca21bdcf5e2ad77bc13d86cfcea8>
- python39Packages.backcall <https://gist.github.com/3f1a4928c73f2d8d61fc7b58eb60c314>
- python39Packages.blinker <https://gist.github.com/f1178c03938902d06fddb9ac29f97622>
- python39Packages.click <https://gist.github.com/4ff7fb6bc0607236d02c545a849712e8>
- python39Packages.entrypoints <https://gist.github.com/a6dbeec8ec3107e5235b36dd7547b740>
- python39Packages.et_xmlfile <https://gist.github.com/8f1167d2ed033450f98e5b9a46b141c9>
- python39Packages.execnet <https://gist.github.com/088c0bff8985b0c9caa37bd02573fb95>
- python39Packages.flake8 <https://gist.github.com/74a1ef8302f6fd5699000a10f957fac0>
- python39Packages.flaky <https://gist.github.com/195dfcf22bf468f3b727aa28fcb146c6>
- python39Packages.freezegun <https://gist.github.com/084355ede2982e919cc651eb3079e643>
- python39Packages.gunicorn <https://gist.github.com/bb55aa965f89e43fbcf07e76b8c0081b>
- python39Packages.intreehooks <https://gist.github.com/571730a74f014d782052c28e907abe44>
- python39Packages.iso8601 <https://gist.github.com/76dba3551ca5eef225467a5b0348e3cb>
- python39Packages.jdcal <https://gist.github.com/094cf64b40c774e127d4f863fba53fad>
- python39Packages.jinja2 <https://gist.github.com/da0f26236e09173014310c504ee12642>
- python39Packages.locket <https://gist.github.com/19f3b084e30c4f120079687d9500e6cc>
- python39Packages.mccabe <https://gist.github.com/a8d7c6397ed5d865b04bb778f01e250c>
- python39Packages.multidict <https://gist.github.com/65df97ed2512da514b4c4fb681888716>
- python39Packages.packaging <https://gist.github.com/fbd7a163b8644eb2d38418cd09ba39d0>
- python39Packages.pep517 <https://gist.github.com/9248cd81d183bacdfe484001aa7bdf18>
- python39Packages.pyasn1-modules <https://gist.github.com/5baab5d0892f9f13458706939b4b13fd>
- python39Packages.pydocstyle <https://gist.github.com/8dd50d1abfb4eda66d53574bd365884d>
- python39Packages.pylama <https://gist.github.com/585b87fb6f92ae93c460a602e23c15cb>
- python39Packages.pytest <https://gist.github.com/1ee5c07d4597e5648789be5a1a82a8e9> (python39Packages.pytest_6)
- python39Packages.pytest-asyncio <https://gist.github.com/eb4c5ae97634b7f4bce9afaab3fed4ae>
- python39Packages.pytestcov <https://gist.github.com/033dc78c4e8d6d690e3f762cef7cb06b> (python39Packages.pytest-cov)
- python39Packages.pytest-expect <https://gist.github.com/32c5428781a09e8da582ed9029cf0fd2>
- python39Packages.pytest-flake8 <https://gist.github.com/405b17c0f817fa18e4747401081a61e2>
- python39Packages.pytest-forked <https://gist.github.com/62cd98394fa3cbfd87f8c21ab0d3c652>
- python39Packages.pytest-freezegun <https://gist.github.com/85de92889da6d8abcb1e7f7e3efa8999>
- python39Packages.pytest-mock <https://gist.github.com/0bb037a79eb223f06280d80aab48ba01>
- python39Packages.pytestrunner <https://gist.github.com/f7c9b8bd3cc3910d7169724b437704d5> (python39Packages.pytest-runner)
- python39Packages.pytest-subtests <https://gist.github.com/2364bbfa5a837c2172090de5e34f353c>
- python39Packages.pytest-timeout <https://gist.github.com/7074e23f06523df8de34479f8c4704a3>
- python39Packages.pytoml <https://gist.github.com/2212232a863b4e48276e453be381ac60>
- python39Packages.send2trash <https://gist.github.com/2236a386dbe490a1e4474ea292f99bea>
- python39Packages.simplejson <https://gist.github.com/d3d91b36cbf92a1be242acbbaebbb807>
- python39Packages.sqlparse <https://gist.github.com/4550de0e7841817dedc97a0049aeed05>
- python39Packages.text-unidecode <https://gist.github.com/4f63dd2a27c0e46aa9adf14fcf7be98c>
- python39Packages.webencodings <https://gist.github.com/3239a3997c970fc7da47ce27055af561>
- python39Packages.yarl <https://gist.github.com/5803bfe6862506ef0686a7412e1fe50f>
