From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pylint: fix build on darwin
Date: Fri, 19 Mar 2021 03:59:52 +0000
Message-ID: <116814.c802534076@nixpkgs.nixlore.dev>
In-Reply-To: <116814@nixpkgs.nixlore.dev>
References: <116814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116814#issuecomment-802534076
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116814` at 12238b08 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages marked as broken and skipped:

- bonfire
- nagstamon
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.shap
- python38Packages.skorch
- python38Packages.sunpy
- python38Packages.textacy
- python39Packages.optuna
- python39Packages.skorch
- ...

  17 packages failed to build (new failures):

- cmake-format <https://gist.github.com/0c38cb02b0ba9ea888194555cae3e9ec>
- python38Packages.aioamqp <https://gist.github.com/7d6850efc76c6dc08e617e20e2c0bd74>
- python38Packages.pylint-django <https://gist.github.com/5dd65f7265b58214dd34883acfec62a0>
- python38Packages.pysonos <https://gist.github.com/b1d0221b2fd03d7fe54a7524888117a9>
- python38Packages.rabbitpy <https://gist.github.com/02225feb5cfc15e6906b85558d7b0496>
- spyder <https://gist.github.com/d506df4944ac4c85a79704cc9110ef32> (python38Packages.spyder)
- python39Packages.aioamqp <https://gist.github.com/b5401713cb3c17d14cfdbb07f0d2e089>
- python39Packages.pylint-django <https://gist.github.com/6a7aec52676af7ebdffe36729df5a26a>
- python39Packages.pyls-black <https://gist.github.com/6d220c30918db60470748b8b6f0a48ad>
- python39Packages.pyls-isort <https://gist.github.com/2be08f5781ca70a51a729514bfb97b9a>
- python39Packages.pyls-mypy <https://gist.github.com/a5145b03cfad920a185f6bf7fe355691>
- python39Packages.pyls-spyder <https://gist.github.com/8a96c3994b6d88f35463f329331968bd>
- python39Packages.pysonos <https://gist.github.com/66899a8425286653315495b8bb8426c6>
- python39Packages.python-language-server <https://gist.github.com/05bb4d532d94902f30205350ef9aba6e>
- python39Packages.rabbitpy <https://gist.github.com/14fba00e5d9ebe997eb984c2a79b8c22>
- python39Packages.spyder <https://gist.github.com/5c71717b3bf5e0455ef5505463381ff5>
- python39Packages.spyder_3 <https://gist.github.com/b4a900e6df44868cd39a1cde18ae4c47>

  502 packages skipped due to time constraints:

- aiodnsbrute
- ansible-lint (python38Packages.ansible-lint)
- apache-airflow
- appdaemon
- archivy
- aws-google-auth
- azure-cli
- backblaze-b2
- backintime (backintime-qt)
- backintime-common
- ...

  63 packages built successfully:

- buildbot <https://gist.github.com/8f7619cd5c3b963fae939bec25c8fdfa> (python38Packages.buildbot)
- buildbot-full <https://gist.github.com/123060fd13a055c1bc4bf5538993598f> (python38Packages.buildbot-full)
- buildbot-ui <https://gist.github.com/553c5b15c3c2924eb50bed786d58a24e> (python38Packages.buildbot-ui)
- buku <https://gist.github.com/95953e2a39e00df2679d8e605a189f10>
- conan <https://gist.github.com/036b40b60aea009e41eed5d97e4635ea>
- python38Packages.anyio <https://gist.github.com/7f751abef46ff07f0de54a498bb8b3f2>
- python38Packages.azure-core <https://gist.github.com/056307c1641febd61b37eb4828274940>
- python38Packages.diff_cover <https://gist.github.com/6b2038844f8e761a86f166cd235d630b>
- python38Packages.httpcore <https://gist.github.com/e86a9115df8ee4bee891cbc935e609e2>
- python38Packages.httpx <https://gist.github.com/bbc984832ba4c7946a8e1e3ca55e7da4>
- python38Packages.jeepney <https://gist.github.com/5a63f7cf82360a645b05676491e0f904>
- python38Packages.keyring <https://gist.github.com/7613ea0b59aaf2ba1f235f1ce93d9671>
- python38Packages.msrest <https://gist.github.com/02d4b40440871c347fdc0b3cd9ce7d06>
- python38Packages.pamqp <https://gist.github.com/a6b7bb3cea526f575136e62bf27b9cb0>
- python38Packages.phik <https://gist.github.com/24d2614b982a944fda5aad6efd381dfc>
- python38Packages.poetry <https://gist.github.com/e215025d4578dea5d38e3aa81be39b4d>
- python38Packages.pyfuse3 <https://gist.github.com/3b52e7d1cb766a054c69204731a7ef22>
- python38Packages.pylint <https://gist.github.com/0e33be73a638a76c2fdd4b86bacd9c53>
- python38Packages.pylint-celery <https://gist.github.com/989cf92d98f13a791e205e9343924874>
- python38Packages.pylint-flask <https://gist.github.com/e618c392c16cd6bc29bddd96684ba340>
- python38Packages.pylint-plugin-utils <https://gist.github.com/1c38fd3ea6da34d366442360f088b9e5>
- python38Packages.pyls-black <https://gist.github.com/cae498383d13b519dafc5bdc84e8d3fe>
- python38Packages.pyls-isort <https://gist.github.com/461d05fba23bbf343a20e9b538ba1427>
- python38Packages.pyls-mypy <https://gist.github.com/81e5eeb42b58c1cdad202c6a21a2c2c7>
- python38Packages.pyls-spyder <https://gist.github.com/0f3906763b0924f2352bc19cd3439edd>
- python38Packages.pynput <https://gist.github.com/e30e24f10bf576e6bd79980fbf03ee4d>
- python38Packages.pytest-pylint <https://gist.github.com/5e6d6d2f04616310e64602080cd85b6f>
- python38Packages.pytest-trio <https://gist.github.com/a44291414f2289d5b6de0795c0196e29>
- python38Packages.python-language-server <https://gist.github.com/94d9e48350c45255444268be358daf64>
- python38Packages.pytile <https://gist.github.com/45ade55f67d747db76147d1318354f00>
- python38Packages.respx <https://gist.github.com/98121c69cc8d2c362279c11e093754b5>
- python38Packages.rich <https://gist.github.com/f69f88006014e1205fb37f5fe6883877>
- python38Packages.secretstorage <https://gist.github.com/e223548097804acb0a71aa6005fd52d1>
- python38Packages.setuptools-lint <https://gist.github.com/cf660348215ec2b422be548d01e678b1>
- python38Packages.spyder_3 <https://gist.github.com/e361780aaa93b2c7eb243ea3cb9ae165>
- python38Packages.tqdm <https://gist.github.com/37c12f187a2d8ea716b782e244a6bf18>
- python38Packages.trio <https://gist.github.com/61d23f4796ec6cf296d662b1d38bd733>
- python39Packages.anyio <https://gist.github.com/7242fcc0f442c1ed0e67d5a867ae8a4a>
- python39Packages.azure-core <https://gist.github.com/f10c9c73ee769c1791bc658bbbf26d4b>
- python39Packages.buildbot <https://gist.github.com/9cf3044447b77ba36e3fb1a2a6f49f5d>
- python39Packages.buildbot-full <https://gist.github.com/fb6b27faa9025781b98ca1759f83e5bc>
- python39Packages.buildbot-ui <https://gist.github.com/e348fb0362bef7dee2d3dd50c63ea081>
- python39Packages.diff_cover <https://gist.github.com/8d4ebd8780db37f7d84da03de46516b7>
- python39Packages.httpcore <https://gist.github.com/6ccca12f28dfd3e246b5491bc1f5b373>
- python39Packages.httpx <https://gist.github.com/ce2f5bcda9dc2e8bbae2a3cf8cc68775>
- python39Packages.jeepney <https://gist.github.com/8ba9b677d42186acdc9a2af132aa29d8>
- python39Packages.keyring <https://gist.github.com/03b06d6cb2f6dccb51de51b660a46158>
- python39Packages.msrest <https://gist.github.com/22dcea9673c267d906691d78cc945603>
- python39Packages.pamqp <https://gist.github.com/258d65530e9b0ec7fb81f1db100fb760>
- python39Packages.pyfuse3 <https://gist.github.com/1bcb09a114c8535384a29066a36858f0>
- python39Packages.pylint <https://gist.github.com/0f6d015e3973a73e8973c2c415d6f6fd>
- python39Packages.pylint-celery <https://gist.github.com/c140cbf419ee829b5f42ae7602930c48>
- python39Packages.pylint-flask <https://gist.github.com/6770eed056cfabf829c4174ff77813a4>
- python39Packages.pylint-plugin-utils <https://gist.github.com/21850d2c0bbfb43fe74df5ea121ff164>
- python39Packages.pynput <https://gist.github.com/69e1a6bc07aa304158222afe404463f3>
- python39Packages.pytest-pylint <https://gist.github.com/94c16602e34d163788d72f5a30e4d2cc>
- python39Packages.pytest-trio <https://gist.github.com/d467584da06c6228876b18bb364fbb69>
- python39Packages.respx <https://gist.github.com/2784fd1288a1b4f57e77422fd7bf8298>
- python39Packages.secretstorage <https://gist.github.com/616267ba81af6a142a6044a13baa9665>
- python39Packages.setuptools-lint <https://gist.github.com/20cea9fe3dd4e53932708d69594ac9d4>
- python39Packages.trio <https://gist.github.com/940cf11a6af3ba4023bd3bc8bf7a3bd4>
- thonny <https://gist.github.com/fcc8892af6102b1f42b42b6bf02f103e>
- topydo <https://gist.github.com/29b13cdaab86b599e75cf17470b04971>

--------

Result of `nixpkgs-review pr 116814` at 12238b08 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  19 packages marked as broken and skipped:

- bonfire
- nagstamon
- python38Packages.datashader
- python38Packages.ignite
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.shap
- python38Packages.skorch
- python38Packages.spacy
- python38Packages.sunpy
- ...

  17 packages failed to build (new failures):

- cmake-format <https://gist.github.com/8abfe8b106e7ee1977600316c5e94740>
- python38Packages.aioamqp <https://gist.github.com/21053e0b9f8e0d474cf326fc39c102ae>
- python38Packages.pylint-django <https://gist.github.com/2bc1c08d3e7f2e30d28917e45748c963>
- python38Packages.pysonos <https://gist.github.com/ac815297258050331239b18f09579928>
- python38Packages.rabbitpy <https://gist.github.com/f90f9f86cf37c4deec88e778f145c9a5>
- spyder <https://gist.github.com/8ff830bc3261558aa87c499c0490fa7e> (python38Packages.spyder)
- python39Packages.aioamqp <https://gist.github.com/0da5a3f3eec7026dd1d314b716c9f211>
- python39Packages.pylint-django <https://gist.github.com/2bcce9a8305d28ba5ca871c7b0082ec4>
- python39Packages.pyls-black <https://gist.github.com/b1eba97f2704049965d0511030df1960>
- python39Packages.pyls-isort <https://gist.github.com/86302e510317986621d535c5385ebf0c>
- python39Packages.pyls-mypy <https://gist.github.com/c75279e07b3bf0de93799721896f518c>
- python39Packages.pyls-spyder <https://gist.github.com/5072d532e4fb11cc8e42e39da98dc56b>
- python39Packages.pysonos <https://gist.github.com/060d88f4956c25402401dcf52d6212e0>
- python39Packages.python-language-server <https://gist.github.com/c94772fa7a89e05baf377da5366eb0f9>
- python39Packages.rabbitpy <https://gist.github.com/f677b0d54c2efbffd311935ee337f852>
- python39Packages.spyder <https://gist.github.com/6f4a8e01c61765206727b0024171bb56>
- python39Packages.spyder_3 <https://gist.github.com/6ae216f3ee05ab5f0aff9bd207cc34f3>

  491 packages skipped due to time constraints:

- aiodnsbrute
- ansible-lint (python38Packages.ansible-lint)
- apache-airflow
- appdaemon
- archivy
- aws-google-auth
- azure-cli
- backblaze-b2
- backintime (backintime-qt)
- backintime-common
- ...

  57 packages built successfully:

- buku <https://gist.github.com/d3ad358ba56ac9e85bd1ec43803ac8ec>
- conan <https://gist.github.com/c569246db44a039abfe4b4658368a691>
- python38Packages.anyio <https://gist.github.com/6e9124457a9539436979dffb3485d2c7>
- python38Packages.azure-core <https://gist.github.com/793b71f1e98c6fc5ef1951da6fdd031b>
- python38Packages.diff_cover <https://gist.github.com/a56be3c83a94e168cb822ee9a70c18d2>
- python38Packages.httpcore <https://gist.github.com/ff2248077482a81b34835f80106bc56e>
- python38Packages.httpx <https://gist.github.com/e8dc0a6989a87e9b79e5d920a3ae9e90>
- python38Packages.jeepney <https://gist.github.com/4cf4746359e84e93a9f559faee68a27d>
- python38Packages.keyring <https://gist.github.com/07248d39047604463bd6e98c7b89aed5>
- python38Packages.msrest <https://gist.github.com/190f6aae4674484384e37f6c3d272f1e>
- python38Packages.pamqp <https://gist.github.com/fa25c8a3a0863409d7fd2ec77719a437>
- python38Packages.phik <https://gist.github.com/e808e2449c0330d2ad0202270e78f4ad>
- python38Packages.poetry <https://gist.github.com/47a4591e0b9f7ce79b82723a88603f2b>
- python38Packages.pyfuse3 <https://gist.github.com/ab26523ef065c43199e7c0568613401f>
- python38Packages.pylint <https://gist.github.com/80cc4cb5fee9d7c8b001172e9d195f40>
- python38Packages.pylint-celery <https://gist.github.com/5d405a536a975c1e71624b4b5246050e>
- python38Packages.pylint-flask <https://gist.github.com/0679b3848e8ab3c5b6ce56c5b99a9793>
- python38Packages.pylint-plugin-utils <https://gist.github.com/4f8fbcd5ce97198aff9e656a56421ed5>
- python38Packages.pyls-black <https://gist.github.com/4b95dffb5c30191efb54a684c3f22a10>
- python38Packages.pyls-isort <https://gist.github.com/c456eac442178031c2f95695a6df0582>
- python38Packages.pyls-mypy <https://gist.github.com/428608f38b7fe0f7571a8ccbdb85bd47>
- python38Packages.pyls-spyder <https://gist.github.com/e0719d3b14a8aff31139a949c3dcc03c>
- python38Packages.pynput <https://gist.github.com/14153011616ed25479aab4862f6175f6>
- python38Packages.pytest-pylint <https://gist.github.com/a5ffc8a352e9ac154564d4636949d682>
- python38Packages.pytest-trio <https://gist.github.com/278402b196f9ae9080cb0db36f56ccf7>
- python38Packages.python-language-server <https://gist.github.com/7292d30ff1d95c6dc0e7a1b0e7ccee1f>
- python38Packages.pytile <https://gist.github.com/65487b7e96aa5a16621c61b4dc98af48>
- python38Packages.respx <https://gist.github.com/dabe93f371f924e2e9fc78917b9dd6fe>
- python38Packages.rich <https://gist.github.com/7c44a3673cdeab9ea22a8a3d91975635>
- python38Packages.secretstorage <https://gist.github.com/0c9914dab989dfc9de4d8ff08129c3e0>
- python38Packages.setuptools-lint <https://gist.github.com/afa9202b131cabfe129f3465514ea89e>
- python38Packages.spyder_3 <https://gist.github.com/8c2e546301fb9e3e7560da72d426c0fc>
- python38Packages.tqdm <https://gist.github.com/10c869fcba8937ab2c87b819291821c2>
- python38Packages.trio <https://gist.github.com/1e585b6eb494bda1ff1df7763c49ada1>
- python39Packages.anyio <https://gist.github.com/9c922c1f1af50119dc4d5e9cae731ecb>
- python39Packages.azure-core <https://gist.github.com/6b77cbd3658f192b99e471e748be9cc7>
- python39Packages.diff_cover <https://gist.github.com/d1342f7fbf6b17a1659369388609c530>
- python39Packages.httpcore <https://gist.github.com/2b2b093c0480ffe2d9670e342e5769fb>
- python39Packages.httpx <https://gist.github.com/ea230b79d97db7d9a70fd989d9678d5f>
- python39Packages.jeepney <https://gist.github.com/c2440c14bc76cea8cfce402b6a07a1a9>
- python39Packages.keyring <https://gist.github.com/b071891deec239f17283b38775d5bd6b>
- python39Packages.msrest <https://gist.github.com/97de99a9b39483039dcbb022df3e48f3>
- python39Packages.pamqp <https://gist.github.com/a2c302ec53d7b70dc4dd05de1110dbe2>
- python39Packages.pyfuse3 <https://gist.github.com/997c8610c17e9b66d2556b71bb6519e4>
- python39Packages.pylint <https://gist.github.com/6bd38403bf2c09ae7d17dbb55cfd6b60>
- python39Packages.pylint-celery <https://gist.github.com/4481f1269cd0f6870d24aca146094b12>
- python39Packages.pylint-flask <https://gist.github.com/9faa2dd934710e54b5cee88618816314>
- python39Packages.pylint-plugin-utils <https://gist.github.com/2f697f297cab6b379b24373e0cee6f61>
- python39Packages.pynput <https://gist.github.com/388c439d76f0fccec2c61736cc67ed55>
- python39Packages.pytest-pylint <https://gist.github.com/892ec4c8aafec37efb02b184d7587ee1>
- python39Packages.pytest-trio <https://gist.github.com/035abbf48dec993990c9ed1980e9b5c2>
- python39Packages.respx <https://gist.github.com/bd4d0762a1397d97afbad9688254e6e3>
- python39Packages.secretstorage <https://gist.github.com/fb0f0ae3a54a14a945d9418348735932>
- python39Packages.setuptools-lint <https://gist.github.com/da0648728c8fcc5bcc847776032c7e03>
- python39Packages.trio <https://gist.github.com/63006c9d844cc917be16d579dbbcf7d0>
- thonny <https://gist.github.com/781dfb5f69deb161895de33c0d41f8d1>
- topydo <https://gist.github.com/92941e0ff322e18ec5d03fa5515da381>
