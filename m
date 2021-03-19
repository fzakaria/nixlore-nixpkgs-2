From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.nbconvert: include templates in search paths
Date: Fri, 19 Mar 2021 16:38:43 +0000
Message-ID: <116937.c802963172@nixpkgs.nixlore.dev>
In-Reply-To: <116937@nixpkgs.nixlore.dev>
References: <116937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116937#issuecomment-802963172
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116937` at 70c260f7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- python38Packages.datashader
- python38Packages.ignite
- python38Packages.kmapper
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.scikit-tda
- python38Packages.shap
- python38Packages.skein
- python38Packages.skorch
- python38Packages.spacy
- ...

  12 packages failed to build:

- python38Packages.jupyterlab-git <https://gist.github.com/6a07a68ab1faf16c32dcadb82dc4c387>
- python38Packages.nbdime <https://gist.github.com/d3b52ab16dbe74ca95323a9e4a362023>
- python38Packages.qiskit-aer <https://gist.github.com/f8c7668276dbe609630099fb67d7872a>
- python38Packages.qiskit-ignis <https://gist.github.com/b28c5b3b8fc8b50fd0c990363ac414ef>
- python38Packages.qiskit-terra <https://gist.github.com/41915c74bad71b43c4695629f592871b>
- spyder <https://gist.github.com/7e043dbf0166fe083e25269d82dc31c8> (python38Packages.spyder)
- python39Packages.jupyterhub <https://gist.github.com/445903071538dbceafa5755445505d2a>
- python39Packages.jupyterlab-git <https://gist.github.com/dcfcc32d8030ec06423d44effec10c6e>
- python39Packages.nbdime <https://gist.github.com/db8626b83e089827a8a00e3977f735f8>
- python39Packages.qiskit-aer <https://gist.github.com/1aee573ef3b04b223dcdd6a3d145a8da>
- python39Packages.qiskit-ignis <https://gist.github.com/127d24e5c60bc553f74b2666dfae5cff>
- python39Packages.qiskit-terra <https://gist.github.com/8fdc27a3c807c4e9cd9b87332b08d43b>

  119 packages skipped due to time constraints:

- aiodnsbrute
- ansible-lint (python38Packages.ansible-lint)
- apache-airflow
- backblaze-b2
- check_systemd
- checkov
- conan
- cq-editor
- deja-dup
- dpt-rp1-py
- ...

  59 packages built successfully:

- jupyter <https://gist.github.com/8ca430c3d59285ac0e81744a1f3e0bc0>
- python38Packages.Pweave <https://gist.github.com/8397272e25d1afcb0de06da27855ef2d>
- python38Packages.ansible-kernel <https://gist.github.com/ff99296d9955d56cfac1a5c7098487ad>
- python38Packages.ansible-runner <https://gist.github.com/f869604a9ba84aff357b63137838fb22>
- python38Packages.holoviews <https://gist.github.com/6bbf72e275131077f778779214045a1a>
- python38Packages.ipyvue <https://gist.github.com/acde8d2301e72246ddf3a71311945f21>
- python38Packages.ipyvuetify <https://gist.github.com/07a62b283a3f9dc82af4b439d227eac0>
- python38Packages.ipywidgets <https://gist.github.com/ef5a57afe2095620446d93283549f031>
- python38Packages.jupyter <https://gist.github.com/a69aabc49f6862635cb893c770e2e6de>
- python38Packages.jupyterhub <https://gist.github.com/ca87595b5e49b4a1e9708eb7ca3d42e0>
- python38Packages.jupyterlab <https://gist.github.com/22126e358d5135dbc4928282791466bf>
- python38Packages.jupyterlab_launcher <https://gist.github.com/0dabdc2047d426966773359eb41c93e8>
- python38Packages.jupyterlab_server <https://gist.github.com/aeb04a9b2a1a7885e8c30795b9dc81d3>
- python38Packages.livelossplot <https://gist.github.com/29e1ac250bd659a6af764e001bf7f9fe>
- python38Packages.modeled <https://gist.github.com/8c6b86f96cc26656779e084ed1920ed5>
- python38Packages.moretools <https://gist.github.com/df4d0b2fc1e21190b3718b52a307fd27>
- python38Packages.nbclient <https://gist.github.com/011463fd1be634f8dfcf9352b8e2d824>
- python38Packages.nbconflux <https://gist.github.com/bbee419d2596aa376122caadaeb5eda7>
- python38Packages.nbconvert <https://gist.github.com/9b80d09b9598c855104a2e8e59bf4556>
- python38Packages.nbsmoke <https://gist.github.com/27448b3e661ed6e113a8bd41435ce6ea>
- python38Packages.nbsphinx <https://gist.github.com/cf93cf0fdba083ee0ecf296b12c0e98d>
- python38Packages.nix-kernel <https://gist.github.com/521d6909af1f42dd5ade2df1623df8a7>
- python38Packages.notebook <https://gist.github.com/0b7422d691eefe67bb2a705ecf3321f5>
- python38Packages.notedown <https://gist.github.com/af4e779a298f132921fc74fbba66f7a3>
- python38Packages.panel <https://gist.github.com/89e3c6f9eb1ae64563dc92670d0246bd>
- python38Packages.papermill <https://gist.github.com/d8d9b5518e9bcd1110d03f8274388aeb>
- python38Packages.phik <https://gist.github.com/0faab07a5a8621d062a37c5ed064a282>
- python38Packages.python-daemon <https://gist.github.com/ee20bf1a451193f070b1d8c0e238339b>
- python38Packages.rich <https://gist.github.com/261affd65cd9c4213110a0bb6810e726>
- python38Packages.robotframework-tools <https://gist.github.com/eeaa9e033f452d6b915b64eb587433a4>
- python38Packages.spyder_3 <https://gist.github.com/eb30c948d0edb3dc64a151b7deb8a1d1>
- python38Packages.tqdm <https://gist.github.com/ab3c8825a0973353962b204b90b4b7aa>
- python38Packages.twine <https://gist.github.com/99fade2425f9de98742d853aba8dbf82>
- python38Packages.vega <https://gist.github.com/a73c13d1836c1125b3c96023d9ae826b>
- python38Packages.widgetsnbextension <https://gist.github.com/fb9d1d9b9db2a1b9b1919c835132d85f>
- python38Packages.zetup <https://gist.github.com/36d0ef04c97962371f6a2809d2f4dc0e>
- python39Packages.Nikola <https://gist.github.com/8bfab028916316256f8837945e8bd473>
- python39Packages.Pweave <https://gist.github.com/649819147d598ea6cb36658c22cca24a>
- python39Packages.ipyvue <https://gist.github.com/356a517572e9779cdbc43c2442a67d06>
- python39Packages.ipyvuetify <https://gist.github.com/57c67dd50de9929da04530d0bf3737d4>
- python39Packages.ipywidgets <https://gist.github.com/d53c85a1104ce401496e342372a11f64>
- python39Packages.jupyter <https://gist.github.com/f33721df75dac6a0b912b8f538703f08>
- python39Packages.jupyterlab <https://gist.github.com/bde0621236e3c2634b73e7cf2176d9e9>
- python39Packages.jupyterlab_launcher <https://gist.github.com/f25ede454a93de86f4f1209acf1dfa09>
- python39Packages.jupyterlab_server <https://gist.github.com/a40e5b6575990afa56f95bd93ebd7cc1>
- python39Packages.livelossplot <https://gist.github.com/ab0edde78667a22306685d50309cc305>
- python39Packages.modeled <https://gist.github.com/a19e3705e2b56ac801aebc171155a477>
- python39Packages.moretools <https://gist.github.com/2c1415b1e74712edb8ec54b09c09a9a0>
- python39Packages.nbclient <https://gist.github.com/9ab19e854c551c8b4b1946b65d7c4696>
- python39Packages.nbconflux <https://gist.github.com/2da58dd31cf06c5a3db1018f321ec266>
- python39Packages.nbconvert <https://gist.github.com/6476b76220ffefb0194f04a1cd0b2fd3>
- python39Packages.nbsphinx <https://gist.github.com/91757aec84a7e180063890b4f41e5bf3>
- python39Packages.nix-kernel <https://gist.github.com/7f23d7854ac4ac63ecfcd093ecafcd9f>
- python39Packages.notebook <https://gist.github.com/7410606748772372ac3787ae7cba98e3>
- python39Packages.notedown <https://gist.github.com/5e7cbd315e09e29d4df1fbc30e93820e>
- python39Packages.robotframework-tools <https://gist.github.com/daefa35e6d1880d059ab6105bd60394d>
- python39Packages.vega <https://gist.github.com/decbd64b38eb53e92ccb47cca8bfbcc2>
- python39Packages.widgetsnbextension <https://gist.github.com/ff0c9d3d28089efffc74c0cb1bb927d3>
- python39Packages.zetup <https://gist.github.com/978b56a83b206b372cc5c4f488b841aa>

  1 suggestion:

- warning: unused-argument

Unused argument: `substituteAll`.
Near pkgs/development/python-modules/nbconvert/default.nix:22:3:
```
   |
22 | , substituteAll
   |   ^
```
--------

Result of `nixpkgs-review pr 116937` at 70c260f7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- ihaskell
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.shap
- python38Packages.skein
- python38Packages.skorch
- python38Packages.sunpy
- python38Packages.textacy
- python39Packages.skein

  6 packages failed to build:

- python38Packages.jupyterlab-git <https://gist.github.com/01bd972efcc29221ea424b809ce06e6a>
- python38Packages.nbdime <https://gist.github.com/7719a7bb4abf2455f7d62b36d0ee6841>
- python38Packages.pywick <https://gist.github.com/e222123f59f7dc447c49e615d82dd231>
- spyder <https://gist.github.com/d5ed39934e74049e7390cd5dd9a20cce> (python38Packages.spyder)
- python39Packages.jupyterlab-git <https://gist.github.com/2fd0ce333323ad65d0e958ba1c183a4a>
- python39Packages.nbdime <https://gist.github.com/b9e48d516197f4b886cd375e485b45e3>

  28 packages skipped due to time constraints:

- apache-airflow
- noto-fonts-emoji
- papis (python38Packages.papis)
- plex-mpv-shim
- python38Packages.Nikola
- python38Packages.datasets
- python38Packages.datashader
- python38Packages.dipy
- python38Packages.graphtage
- python38Packages.ignite
- ...

  166 packages built successfully:

- aiodnsbrute <https://gist.github.com/4c65ffbd9c7707cf4fc46f7cfcaa27df>
- ansible-lint <https://gist.github.com/adcf4ace3f0b0a48c9afd9aa543f62a8> (python38Packages.ansible-lint)
- backblaze-b2 <https://gist.github.com/f2615850231817435ac50fdbb8671bbd>
- check_systemd <https://gist.github.com/dcaea7d8db11151e994567cac88c44fb>
- checkov <https://gist.github.com/74b1b7d3f67112df83f02c062409992b>
- conan <https://gist.github.com/499cf4a9789d35163b2af2650cad0f8c>
- cq-editor <https://gist.github.com/3011a43c6181d4da1b186d9afb01d575>
- deja-dup <https://gist.github.com/564cb9c6455d72781dd5003ef11a6143>
- dpt-rp1-py <https://gist.github.com/bc1ce4b5dbb130f42821831ad7c6e0b2>
- duplicity <https://gist.github.com/0b11f049a31447673f54dbb0c92624fb>
- duply <https://gist.github.com/0402e0661322da9b7af8ea479a34ea79>
- evdevremapkeys <https://gist.github.com/18529294943de77753887a66cb9f5f49>
- evillimiter <https://gist.github.com/96f4df1e566cec30c7969fd1f70948d1>
- ffmpeg-normalize <https://gist.github.com/ece00081691eac00d5a4e4debc75a666>
- gdown <https://gist.github.com/cc830e401d8804833309bf5959b3fd2c> (python38Packages.gdown)
- gnome-keysign <https://gist.github.com/7b652635bc69446350e6fadbbd6dba8f>
- jellyfin-mpv-shim <https://gist.github.com/b2dd13174f971be9940fb355136bd727>
- jupyter <https://gist.github.com/c22e961c1622458eaa344c3ae95362ea>
- kaggle <https://gist.github.com/9783b854f3b2fd6bce214b8aa03f31d6> (python38Packages.kaggle)
- keepkey_agent <https://gist.github.com/4a52d303d2ae4b27ab3d95600d5b5b04> (python38Packages.keepkey_agent)
- ldeep <https://gist.github.com/4bee68b9571f363eed6de12b7d46244c>
- ledger_agent <https://gist.github.com/c459dab334d0301f8548a639c0e7a94a> (python38Packages.ledger_agent)
- lieer <https://gist.github.com/d9776a96faf80ae5edd08531d045aadb>
- luigi <https://gist.github.com/796c0626b98a9cfa2a1c053c9732faac>
- magic-wormhole <https://gist.github.com/d40ec0d5fec89a44ecda5a18ec6ab636> (python38Packages.magic-wormhole)
- manim <https://gist.github.com/d73a52b317ddf3e643b79e7d322e8369>
- mathlibtools <https://gist.github.com/598c002d0546c870bece0cba72d10f94> (python38Packages.mathlibtools)
- mnemosyne <https://gist.github.com/016895c69bd58b338fef35f8012c4b82>
- nrfutil <https://gist.github.com/a1b741a4dee400a089d1d0d2ac8d3f56>
- ocrmypdf <https://gist.github.com/7ca4456205fc2bddc0138fb3fec10cd6>
- piston-cli <https://gist.github.com/af8239a92fa333b914fe7c547d5c1288>
- python38Packages.Pweave <https://gist.github.com/11afba9710cec717fbdcdb65df056c6b>
- python38Packages.afdko <https://gist.github.com/a656b7b8f02acffff040985209f44d86>
- python38Packages.ansible-kernel <https://gist.github.com/d9c9f3901df7d727ad6e2206bcfd282a>
- python38Packages.ansible-runner <https://gist.github.com/d2bf96893e5bab7f42ea2ed4720b5f0c>
- python38Packages.b2sdk <https://gist.github.com/7403cfcf8b599ddcb22129bfb72f2264>
- python38Packages.baselines <https://gist.github.com/77192b957bd0db3e205c2956641bef6d>
- python38Packages.batchspawner <https://gist.github.com/82c560257874bc34e73c95bad57fb5b9>
- python38Packages.cufflinks <https://gist.github.com/1d722f26ff61176f791b02897f21e16a>
- python38Packages.dnachisel <https://gist.github.com/8e3f3e5c071b7f29982801ed478e7d4c>
- python38Packages.dockerspawner <https://gist.github.com/3073ee2fc584187ecf2dc2d6b17b6fdd>
- python38Packages.genome-collector <https://gist.github.com/4dbe5da10d8bf5e146d7715d722897df>
- python38Packages.gradient <https://gist.github.com/ff19529e49cafc973b0fee7b2f98c6a6>
- python38Packages.gradient-utils <https://gist.github.com/cbe9e56f81dbfef50c65683684c9fd04>
- python38Packages.gtts <https://gist.github.com/32322dcfab1ac5ce30b14a68a98b9f75>
- python38Packages.holoviews <https://gist.github.com/fe67f9c63324e333c8e0214b354b600d>
- python38Packages.huggingface-hub <https://gist.github.com/0b8ddf2a928194a6d88c1528432f21e0>
- python38Packages.hvplot <https://gist.github.com/d474fc5fc18badbe1a59bbd696846be1>
- python38Packages.hyperopt <https://gist.github.com/d646de64ab3d55434a8f495d50a271ee>
- python38Packages.internetarchive <https://gist.github.com/b983e10f4982ae206cc61c4ac7a84db0>
- python38Packages.ipydatawidgets <https://gist.github.com/ad1e2845c0c775aac2b62644215ee1a3>
- python38Packages.ipympl <https://gist.github.com/344d834bc0c8008208581ee6661ee233>
- python38Packages.ipyvue <https://gist.github.com/d9c989b1a7a5d50da0f0b69e31fab3b6>
- python38Packages.ipyvuetify <https://gist.github.com/3328b7b68797306ab37a11e67b564feb>
- python38Packages.ipywidgets <https://gist.github.com/d7b64f31bf1fc0a78898870ff182f5bc>
- python38Packages.jupyter <https://gist.github.com/e463a1948000f9a3d3da5ba5f0597295>
- python38Packages.jupyter-sphinx <https://gist.github.com/d61a6689e9617cff4b9b50e7afb201e8>
- python38Packages.jupyterhub <https://gist.github.com/f6513845143d9b7f5ff712f6591e5409>
- python38Packages.jupyterhub-ldapauthenticator <https://gist.github.com/f8de2c6cc39a5e1f269e5cedc771baed>
- python38Packages.jupyterhub-systemdspawner <https://gist.github.com/8b524406a88871c985df297c23d64a4e>
- python38Packages.jupyterhub-tmpauthenticator <https://gist.github.com/96b80c5be87db5f72a102c1b65acf1c6>
- python38Packages.jupyterlab <https://gist.github.com/0a5fc08c137355bece178855e52ab5b2>
- python38Packages.jupyterlab_launcher <https://gist.github.com/053042aa1f6cd797fd3689f8507b8946>
- python38Packages.jupyterlab_server <https://gist.github.com/2d40643b952fbfef75435c06a2735864>
- python38Packages.kmapper <https://gist.github.com/d23303971be1a8251c579d0a6fa8b049>
- python38Packages.labelbox <https://gist.github.com/12f0e981a1d664325b3743e72c9f8dab>
- python38Packages.libagent <https://gist.github.com/a76d8cc32c9f42c55e6226d472ddc6be>
- python38Packages.lightparam <https://gist.github.com/535247f836c383a6454bb3589989b75f>
- python38Packages.livelossplot <https://gist.github.com/29ea2730ce8ecaa029a17d316ba1bbb2>
- python38Packages.lsassy <https://gist.github.com/90febe35cfdcaf5f51a313abe06ea34c>
- python38Packages.mesa <https://gist.github.com/897ab819ce8ca9cea1fe99817397f828>
- python38Packages.modeled <https://gist.github.com/8a6a8b05e770ebcd6b8819384d71d527>
- python38Packages.moretools <https://gist.github.com/98387bc6849e506850b2032b8ea31ffa>
- python38Packages.moviepy <https://gist.github.com/6fce959609062e84fb60d85e09192fe9>
- python38Packages.msldap <https://gist.github.com/a1b84ac4aaf9d4db8f30e9399b7a0ead>
- python38Packages.myfitnesspal <https://gist.github.com/a864a9d781b3e1de096bc4e4017de273>
- python38Packages.nagiosplugin <https://gist.github.com/bc797fb22c8f4bf1defde9268e4c150f>
- python38Packages.nbclient <https://gist.github.com/df7eaafe1f7d932dbc79bce9c950906e>
- python38Packages.nbconflux <https://gist.github.com/4c50e815a04496dad0a5d985c8ba5327>
- python38Packages.nbconvert <https://gist.github.com/8cfacc1a141ce86bbab90983f2a8c222>
- python38Packages.nbsmoke <https://gist.github.com/0429feacf729a8386b9b6ed77b21af6d>
- python38Packages.nbsphinx <https://gist.github.com/f3ab02efba08364d89c2ae077d3e290e>
- python38Packages.ndjson <https://gist.github.com/23f68104102d5a9451c99d675d27e63b>
- python38Packages.nix-kernel <https://gist.github.com/1ef46d51d7564463d5da9e2a84531ddc>
- python38Packages.nltk <https://gist.github.com/167973ffb759aa0aac174e06633070a0>
- python38Packages.notebook <https://gist.github.com/c3ee2615706135bf2c8fc507e5e98f59>
- python38Packages.notedown <https://gist.github.com/eac78339992b3c24178eadd47c05edfd>
- python38Packages.nototools <https://gist.github.com/7fb950d90faff32ef8b2f7f59c36be72>
- python38Packages.oauthenticator <https://gist.github.com/41cbea09f9ec2a4ed0e0d4321a27579b>
- python38Packages.panel <https://gist.github.com/d3937e96362a0222d0ee272087203b77>
- python38Packages.papermill <https://gist.github.com/a333ca9bdc5803e21f55130f4226a17f>
- python38Packages.parfive <https://gist.github.com/2265e44876601533947b36e9d7a02757>
- python38Packages.perfplot <https://gist.github.com/8bf2aab06ba53a9893431e34cc3b731e>
- python38Packages.phik <https://gist.github.com/dab78a6cc27e0700151e2846fddb3f7a>
- python38Packages.plexapi <https://gist.github.com/b6c7f916f574f7493910fec672743e9a>
- python38Packages.proglog <https://gist.github.com/3b17a3df16499a9e1d81e5075b28a0ec>
- python38Packages.pyppeteer <https://gist.github.com/2b5103e713effacce1677269bedb8097>
- python38Packages.pypykatz <https://gist.github.com/0de2dc6420d294758bc6f8d7a50c1e60>
- python38Packages.python-daemon <https://gist.github.com/a86b2e077447a3ca51baf0b121be70f9>
- python38Packages.python-miio <https://gist.github.com/f912d48e78a02e23c4455aface8a0cfa>
- python38Packages.python-mpv-jsonipc <https://gist.github.com/c981872e1a94b617417ab7286d67b243>
- python38Packages.rbtools <https://gist.github.com/a457dab3dc3ce6706649cf66d54a03c0>
- python38Packages.rich <https://gist.github.com/3c4f647c1a7755ff74f6347f2d7760fb>
- python38Packages.rising <https://gist.github.com/df5fa649b118cc3b2cd32689cdd42051>
- python38Packages.robotframework-tools <https://gist.github.com/984b45417a8d4e02c79301825db9064c>
- python38Packages.sacremoses <https://gist.github.com/a583a6daf832e85a64810f3819cc54f9>
- python38Packages.salmon-mail <https://gist.github.com/5c1814226db47e1bcdc5164795c3cbb3>
- python38Packages.scikit-tda <https://gist.github.com/2390ac779cfe04ead44a1d2508387f64>
- python38Packages.spyder_3 <https://gist.github.com/986d1b17d94359c5f15e6635b44c132f>
- python38Packages.stytra <https://gist.github.com/b7bb593a922f3f0f2fbb2db1154f9be3>
- python38Packages.surepy <https://gist.github.com/d784be598c525594b2c2fb0e266e5714>
- python38Packages.thinc <https://gist.github.com/7d71006b8f15da3bf9e3878f0ded6511>
- python38Packages.toggl-cli <https://gist.github.com/b8402da67bd45638f91d9a1f8306652d>
- python38Packages.tqdm <https://gist.github.com/b65195fba1e732257577fec934b5c1b6>
- python38Packages.transformers <https://gist.github.com/cfebb7a308aca96e837dede29f4094e8>
- trezor_agent <https://gist.github.com/8a356d95892de7b1d88f7becb0a8ee7c> (python38Packages.trezor_agent)
- python38Packages.tubeup <https://gist.github.com/47ad621f471449328e33951a2ad62291>
- python38Packages.twine <https://gist.github.com/bc976a687eef792521c86aba51832846>
- python38Packages.vega <https://gist.github.com/ebb009760ea8dc2d5d0bc46811d83e8a>
- python38Packages.widgetsnbextension <https://gist.github.com/e555c878b005051600b12cc275734d77>
- python38Packages.zetup <https://gist.github.com/80038f09c404b95cc3cdb62856a35c3a>
- python39Packages.Pweave <https://gist.github.com/cb16d0204cfd0f04cc03d77614859f7b>
- python39Packages.batchspawner <https://gist.github.com/84422c48778580f1ce823ad1ba5d5e23>
- python39Packages.cufflinks <https://gist.github.com/cd5c64351d2edf218d873dbc040cad7d>
- python39Packages.dockerspawner <https://gist.github.com/9c3ec9ba0f4cc9f765363598ec867b1a>
- python39Packages.ipydatawidgets <https://gist.github.com/2fc31cf2d2eb6026cc5644d728bdf4aa>
- python39Packages.ipympl <https://gist.github.com/9a7467122660e6fb2426c23f00e274c7>
- python39Packages.ipyvue <https://gist.github.com/3844ecb79f0e7848911be69231c87407>
- python39Packages.ipyvuetify <https://gist.github.com/0114dc53f32626399180374e369cd37e>
- python39Packages.ipywidgets <https://gist.github.com/6e6e3d140ed27ef540b0841983ad563d>
- python39Packages.jupyter <https://gist.github.com/f2827941beb9bad0ab32cf8f44708c1d>
- python39Packages.jupyter-sphinx <https://gist.github.com/8df0621d8ea70aa251cb0aaa544a97c1>
- python39Packages.jupyterhub <https://gist.github.com/74b2f436ac2096055b784947398bde49>
- python39Packages.jupyterhub-ldapauthenticator <https://gist.github.com/b0aa134d361ecce299cc81f8416ba434>
- python39Packages.jupyterhub-systemdspawner <https://gist.github.com/3d0f768c8547a618ea4bfc24e760ee66>
- python39Packages.jupyterhub-tmpauthenticator <https://gist.github.com/d3eb2cd2fa89a114288d9a83b7532648>
- python39Packages.jupyterlab <https://gist.github.com/34337124107be33b3da9c7544c58105a>
- python39Packages.jupyterlab_launcher <https://gist.github.com/4a42217261346e181602a2d4986d83be>
- python39Packages.jupyterlab_server <https://gist.github.com/d6d1cad9a27e6ce5e8e46b11d2201d31>
- python39Packages.kmapper <https://gist.github.com/e634755d58c0610e7dae38f01c944b9a>
- python39Packages.lightparam <https://gist.github.com/1ba7d3e73bd8dac1e0d3d9492660ad5c>
- python39Packages.livelossplot <https://gist.github.com/96dac73c5288b4d644f610a71200c1b8>
- python39Packages.modeled <https://gist.github.com/3f8eee577f2846dd6892f512936ff2d2>
- python39Packages.moretools <https://gist.github.com/2b3dd8e3e8c6a03389cdd849a66e7cee>
- python39Packages.nbclient <https://gist.github.com/79ddb0290b5f4f7d2a5bdcd58e5fa42e>
- python39Packages.nbconflux <https://gist.github.com/461bdfa6be31e64707d746aedec35ac9>
- python39Packages.nbconvert <https://gist.github.com/512e6a7b0defd50f553580e4d47745bd>
- python39Packages.nbsphinx <https://gist.github.com/11ccc0a5d5326a5da21ffd46204f9444>
- python39Packages.nix-kernel <https://gist.github.com/34555537aeec94e9b35f4e10c0ff38d5>
- python39Packages.notebook <https://gist.github.com/59a097564fe0ddcc9c4f73c7f791de37>
- python39Packages.notedown <https://gist.github.com/150286d1f861eaedd79b687a389b9c53>
- python39Packages.oauthenticator <https://gist.github.com/4d5aeb790dae26417eeb748ecda049e9>
- python39Packages.qiskit-aer <https://gist.github.com/a33dc9f32d2ab0b379cf7000fe7e014e>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/7112a8cca760409902e6688eec39cca0>
- python39Packages.qiskit-ignis <https://gist.github.com/c7ead716187dc7e6f4d74f85d4ec55e7>
- python39Packages.qiskit-terra <https://gist.github.com/35fc0116416173c656771bd4f8b61590>
- python39Packages.robotframework-tools <https://gist.github.com/7533db942ea4ac5a4d2ec8974345fe9c>
- python39Packages.vega <https://gist.github.com/75d3211c4fa8337655173f0941a9c7e6>
- python39Packages.widgetsnbextension <https://gist.github.com/7b405f1043b1ee8610a312fff50d3d59>
- python39Packages.zetup <https://gist.github.com/17f4b6658eb3f37842cfef3e6e721c77>
- r128gain <https://gist.github.com/244d380008a06314fe48ae45afc73cdf>
- sacad <https://gist.github.com/00deca2fc09e055906ec18d3f3552548>
- tartube <https://gist.github.com/1f0df0c8d7dfdbc77f962361130b28ab>
- theharvester <https://gist.github.com/01ab924f492c686eb941bcca9b304413>
- tinyprog <https://gist.github.com/58ce7987f55b286927d5f0f1f3d70aea>
- urlwatch <https://gist.github.com/25d564adf73ebf92dbb58eb0c177a57a>

  1 suggestion:

- warning: unused-argument

Unused argument: `substituteAll`.
Near pkgs/development/python-modules/nbconvert/default.nix:22:3:
```
   |
22 | , substituteAll
   |   ^
```
