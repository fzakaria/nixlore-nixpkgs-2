From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watson: 1.10.0 -> 2.0.0
Date: Fri, 19 Mar 2021 11:48:29 +0000
Message-ID: <116831.c802777248@nixpkgs.nixlore.dev>
In-Reply-To: <116831@nixpkgs.nixlore.dev>
References: <116831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116831#issuecomment-802777248
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116831` at aa3ed75a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  28 packages marked as broken and skipped:

- bareos
- bonfire
- cassandra_2_1
- cassandra_2_2
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- linuxPackages-libre.virtualbox
- linuxPackages_hardkernel_4_14.virtualbox
- ...

  5 packages failed to build (new failures):

- backblaze-b2 <https://gist.github.com/8cdcef696f9ac2cedea2b1de034564b1>
- python38Packages.ics <https://gist.github.com/2d16c23f6c82d4f56f821415cb6a82fa>
- python39Packages.ics <https://gist.github.com/99872e349273f866a713b6f9b4d66452>
- python39Packages.rainbowstream <https://gist.github.com/7408c52a6404e471d5ae83949a01f302>
- rapid-photo-downloader <https://gist.github.com/d0269ca33ad2a58b1c5d9b4a5670141f>

  744 packages skipped due to time constraints:

- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- alloy4
- antlr
- antlr3 (antlr3_5)
- antlr3_4
- ...

  67 packages built successfully:

- black <https://gist.github.com/3208c49041b596c1ae572655a80cde11> (python38Packages.black)
- buku <https://gist.github.com/6db8375a0bdb3cec4b86abfb5752d275>
- cookiecutter <https://gist.github.com/42fe6149a327132ae6a0194e22086595> (python38Packages.cookiecutter)
- duplicity <https://gist.github.com/0b559f1f33edda4793a754b2c7a04346>
- gnome-passwordsafe <https://gist.github.com/df2fce9b23ad8f9fc27663ec239064de>
- python38Packages.afdko <https://gist.github.com/5cc951855ad23af82e87c397289f4e2f>
- python38Packages.aiohttp <https://gist.github.com/fc0d85a89574e9efdda385e314b68ec6>
- python38Packages.aiohttp-cors <https://gist.github.com/73575081538cc7c7b38e846acf4b6aca>
- python38Packages.arrow <https://gist.github.com/e5bbebfbe0822f90afdcb78e448869c6>
- python38Packages.b2sdk <https://gist.github.com/3244851341376a9922cf3f49bb209be5>
- python38Packages.booleanoperations <https://gist.github.com/fe08df7e1740cad98c83bf84592c1037>
- python38Packages.brotlipy <https://gist.github.com/77dc369cb25b81279eea5ffb71cb53a0>
- python38Packages.construct <https://gist.github.com/7e3b42743413b86fb6fc89323658a839>
- python38Packages.defcon <https://gist.github.com/13c0a34ec85aa18a56133edd5401f01f>
- python38Packages.django-q <https://gist.github.com/1eb8c5065e4d3d8e7492caa01e4c0eb0>
- python38Packages.flask-admin <https://gist.github.com/0ad16dba2fa835069fcff0cc1f04024c>
- python38Packages.fontmath <https://gist.github.com/355b5129efb2ba814f6d9352d4bd87ea>
- python38Packages.fontparts <https://gist.github.com/454d0b2478018d6b47e43cd4c3154dd7>
- python38Packages.fontpens <https://gist.github.com/d6e09b9725d5c4c4236d663eaea76b17>
- python38Packages.fonttools <https://gist.github.com/b1e3026e4697eb816286fec0ce9d11ef>
- python38Packages.httpbin <https://gist.github.com/fc3c6187bf1cdc139084931f1f2b7325>
- python38Packages.hyperkitty <https://gist.github.com/c3ff9f717d87255a99194df4fbe0a12b>
- python38Packages.inform <https://gist.github.com/efa1a45be08c44eabe8dcfcb01d8ad6c>
- python38Packages.jinja2_time <https://gist.github.com/42d51017b2298c1c8ead070cf55aef67>
- python38Packages.ledgerwallet <https://gist.github.com/a8d6c67526a0231bc9c528fbc547b274>
- python38Packages.mutatormath <https://gist.github.com/b2cdaf6a9dc3bfe7fb4e1e5fdf4dfa74>
- python38Packages.nestedtext <https://gist.github.com/70f0cc47b590c335d00160857da6e36e>
- python38Packages.nototools <https://gist.github.com/06d4f89bbfd0f7f48984b97c28b38dff>
- python38Packages.pproxy <https://gist.github.com/2d8ad4b6bb06a7c11c741687ac6dbef5>
- python38Packages.psautohint <https://gist.github.com/a25266e241407fa3ef38debaedbbc52a>
- python38Packages.pykeepass <https://gist.github.com/2a88467e838b2f47335281de0611e77d>
- python38Packages.pytest-httpbin <https://gist.github.com/feb267c5bbb7129ee71b8eea18192146>
- python38Packages.python-miio <https://gist.github.com/9f0281a02a2100e162efde00225c1d16>
- python38Packages.qiskit <https://gist.github.com/7e48618559e39c821bbd19fe4a7ff613>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/04e8af3cea90ca34fecea3f5ab7607f5>
- python38Packages.rainbowstream <https://gist.github.com/c4b62f00e907f1c24b2cabe8e81951bf>
- python38Packages.snapcast <https://gist.github.com/a5d13d098523d09384029ea7cd28b505>
- python38Packages.stravalib <https://gist.github.com/330944b882120d6a2461f3c6228564df>
- trezorctl <https://gist.github.com/22042e8fe3e32eb1d0b50f52a9d7ce57> (python38Packages.trezor)
- python38Packages.ufoprocessor <https://gist.github.com/48462d01a82549cfe677eae1c9612722>
- python38Packages.uvloop <https://gist.github.com/5b82365bce931a56d1e04358cfccc9ac>
- python38Packages.vcrpy <https://gist.github.com/29f7524ddb807ccb5a9d21a0ff8bbb49>
- python39Packages.aiohttp <https://gist.github.com/6a577b9eec70d3d4d9f7b583cf54b0c7>
- python39Packages.arrow <https://gist.github.com/09ef92841116692d089899c969d4ccd1>
- python39Packages.brotlipy <https://gist.github.com/96250058d082f7aa34a3f97f3ab7330a>
- python39Packages.construct <https://gist.github.com/e4ed14630edba99faf54925328ffe25c>
- python39Packages.cookiecutter <https://gist.github.com/a0937f9e78709b83dffa5e1525284b83>
- python39Packages.django-q <https://gist.github.com/615046f2883556ac8c7d0c7ddd4fa065>
- python39Packages.flask-admin <https://gist.github.com/5ce791516a18b9d174fe48f9bbcce64c>
- python39Packages.httpbin <https://gist.github.com/62dc760a9c84870134ef5c941a6ea7f9>
- python39Packages.hyperkitty <https://gist.github.com/6b0cc51d815d1aa6d15dc9e2b891f257>
- python39Packages.inform <https://gist.github.com/e339f7d5b2edfe76177543b88cb2c7aa>
- python39Packages.jinja2_time <https://gist.github.com/9f575673845333cab5949cf95d96ac54>
- python39Packages.ledgerwallet <https://gist.github.com/2fc1dfd3a6352537730bd8989dbb77c3>
- python39Packages.nestedtext <https://gist.github.com/5d213aaebe4d4a1389dce9a1734b2295>
- python39Packages.pproxy <https://gist.github.com/94dcff120cdacb00e572209689f33dc9>
- python39Packages.pykeepass <https://gist.github.com/b84d6fb3735cdce569665acbde8ac5a1>
- python39Packages.pytest-httpbin <https://gist.github.com/34f0ac8b7c45305aa2e251599cbc46a6>
- python39Packages.qiskit <https://gist.github.com/f6bcfea220920208210859b480c2ade0>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/767aaa69fc2f317b428f9cf5dfbec30b>
- python39Packages.snapcast <https://gist.github.com/424f35f294a85c40a5bef402dab27565>
- python39Packages.stravalib <https://gist.github.com/4432951ae228fff98677a834b550304c>
- python39Packages.trezor <https://gist.github.com/73be200f67e9b819c37a7640c780a995>
- python39Packages.uvloop <https://gist.github.com/d15d30fd9d8da30996879e82b7b042b4>
- python39Packages.vcrpy <https://gist.github.com/ff213341006b82f80282c395a02ad968>
- topydo <https://gist.github.com/08f6eb4b19e16a87c89ba9df8ea84f7f>
- watson <https://gist.github.com/f288521aed9dd88814a412cba07fe083>

--------

Result of `nixpkgs-review pr 116831` at aa3ed75a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  41 packages marked as broken and skipped:

- bareos
- bonfire
- cassandra_2_1
- cassandra_2_2
- openmodelica
- opentsdb
- pepper
- pig
- polymake
- processing
- ...

  8 packages failed to build (new failures):

- backblaze-b2 <https://gist.github.com/9dfc4d105321ed2bae13fd261317087d>
- python38Packages.ics <https://gist.github.com/228d7833094de65822d46b6c8bea4186>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/a4f79a1cdf8a489276b16a3d5cacb17b>
- python39Packages.ics <https://gist.github.com/e73811aa899f842b90264f4b2c4666a6>
- python39Packages.qiskit <https://gist.github.com/9889d0d706c5537f5aff0aedd6040521>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/245f561f087bf6c4441b8411ba55762d>
- python39Packages.rainbowstream <https://gist.github.com/a28754e4fd6cfa488223d7bc2e2b3ba9>
- rapid-photo-downloader <https://gist.github.com/929a60cf51b6a109b8109fcb89475673>

  677 packages skipped due to time constraints:

- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- alloy4
- antlr
- antlr3 (antlr3_5)
- antlr3_4
- ...

  63 packages built successfully:

- black <https://gist.github.com/baea5d90c78af32799697d13edefb158> (python38Packages.black)
- buku <https://gist.github.com/6983c51bef2e3c50ccbc67e0fddac580>
- cookiecutter <https://gist.github.com/1f3487efa6021ef15f72d6784e93d68d> (python38Packages.cookiecutter)
- duplicity <https://gist.github.com/1b3897795b27bdc46b35bf6793bccf72>
- gnome-passwordsafe <https://gist.github.com/8378a59427b47d2cf901604fb391f319>
- python38Packages.afdko <https://gist.github.com/160b1d272ec03278d41b16f28f1d6729>
- python38Packages.aiohttp <https://gist.github.com/8206e9b8c1479cc4cdaf1cb384507d5f>
- python38Packages.aiohttp-cors <https://gist.github.com/89e3ae089eaf9d4693696c5ff2592921>
- python38Packages.arrow <https://gist.github.com/4fc1a24c8bc5dad9eb45a38fe3ef3240>
- python38Packages.b2sdk <https://gist.github.com/49adef506b8d6154ea05af10bd2f7666>
- python38Packages.booleanoperations <https://gist.github.com/72d932aba6185e59aa2d01759f957ff4>
- python38Packages.brotlipy <https://gist.github.com/bf52ba60c33df4303e5e9506cf5a480f>
- python38Packages.construct <https://gist.github.com/d2726522bbd55ae5a78a026d1646086c>
- python38Packages.defcon <https://gist.github.com/5e2a80ec3cb5a347a56b69dc1a4d0e4a>
- python38Packages.django-q <https://gist.github.com/21e057f99f7c5240b0d89a123622a1d2>
- python38Packages.flask-admin <https://gist.github.com/d48c5498cd97fea32de51f41e266ed90>
- python38Packages.fontmath <https://gist.github.com/464a454717ee8133d28d33cfcde1cad2>
- python38Packages.fontparts <https://gist.github.com/fc37e8001f694d6979394c9b69337648>
- python38Packages.fontpens <https://gist.github.com/57475ad385af3dd3e907f40122c68a07>
- python38Packages.fonttools <https://gist.github.com/aaef81e6d5d2fc30f77ea73b9deb646e>
- python38Packages.httpbin <https://gist.github.com/0f31a8a396831d6d06aa1eb4268f6ada>
- python38Packages.hyperkitty <https://gist.github.com/b3bbaaa491220fd8c762ab82efddc9bd>
- python38Packages.inform <https://gist.github.com/6d996fef93cfa7f4893f59fc65b78e4f>
- python38Packages.jinja2_time <https://gist.github.com/f33cd239f6921e075b120742768ebfb5>
- python38Packages.ledgerwallet <https://gist.github.com/31927e0facf241c302675938cc5df7b6>
- python38Packages.mutatormath <https://gist.github.com/25dade37138f3d9653728b4e0de9da08>
- python38Packages.nestedtext <https://gist.github.com/4c97ab27470c2f7b32b3da83be96ebba>
- python38Packages.nototools <https://gist.github.com/17b7c9bf0c0b99e1bd12df13f4db96cc>
- python38Packages.pproxy <https://gist.github.com/983dfe7f252f7ba0b28ef25fed82ba62>
- python38Packages.psautohint <https://gist.github.com/17257c8cedd4d25aa44b7cee9e151f41>
- python38Packages.pykeepass <https://gist.github.com/9834aab0618cc9d2d2c82dfc906292f8>
- python38Packages.pytest-httpbin <https://gist.github.com/a8af4b7cb6f0e8331a1b5508141e5455>
- python38Packages.python-miio <https://gist.github.com/29419fc74f1b7f6f0a5c68fc5d37eb70>
- python38Packages.rainbowstream <https://gist.github.com/23b618d8cca6b89eaf877c07d422b618>
- python38Packages.snapcast <https://gist.github.com/302dd89a721994bfe8993c2666724c9d>
- python38Packages.stravalib <https://gist.github.com/72343ba1b8196d0e4999236e2bd25884>
- trezorctl <https://gist.github.com/44f3edfdc712a6a360b996763991f4d1> (python38Packages.trezor)
- python38Packages.ufoprocessor <https://gist.github.com/1817d669a257dd1e7e89e1a63bdfea28>
- python38Packages.uvloop <https://gist.github.com/ad8c72972303b2561882f546fb75901a>
- python38Packages.vcrpy <https://gist.github.com/ee97ef488af99557e91dd08abe1024f3>
- python39Packages.aiohttp <https://gist.github.com/1bd8ce462afa6110b95a93f1de2d30dc>
- python39Packages.arrow <https://gist.github.com/276c517e45b482f6ecf3ab42ebea7223>
- python39Packages.brotlipy <https://gist.github.com/5b109f8caa47c60666fd4a11036e54b6>
- python39Packages.construct <https://gist.github.com/55324c91527760c2ce860865f0b26bb9>
- python39Packages.cookiecutter <https://gist.github.com/6136a8d62c48b94c248c84b5b826c982>
- python39Packages.django-q <https://gist.github.com/c4174715cc569bd17a583003f2079e45>
- python39Packages.flask-admin <https://gist.github.com/a4a5ce5d50340742885d65e83ef0e773>
- python39Packages.httpbin <https://gist.github.com/64b589fc5ed5fd4129a39b7b4b51bcce>
- python39Packages.hyperkitty <https://gist.github.com/c1a66a2129b012a1b6f23741e9782417>
- python39Packages.inform <https://gist.github.com/9ce0f04363e1725e59c636d90a21dcbb>
- python39Packages.jinja2_time <https://gist.github.com/9fa20baef0d9534ff2c3f799d3009cb9>
- python39Packages.ledgerwallet <https://gist.github.com/e48356a3d333beefd96384d491b8e794>
- python39Packages.nestedtext <https://gist.github.com/d2785a8e73fe78be9919fa145be9075c>
- python39Packages.pproxy <https://gist.github.com/2f5f8d538a2230dcd5c2353878b71c9f>
- python39Packages.pykeepass <https://gist.github.com/55c178ced32ab9487da7094b6d3aa201>
- python39Packages.pytest-httpbin <https://gist.github.com/455dc89799bdc9384a2b0edd13b238fe>
- python39Packages.snapcast <https://gist.github.com/5b7f30cc5ccd79ac80b58af436e0506e>
- python39Packages.stravalib <https://gist.github.com/67217cc86e2dde5c2ea446e3ccf7fdbe>
- python39Packages.trezor <https://gist.github.com/b68cf6439699b7910c3ccf17e84b225b>
- python39Packages.uvloop <https://gist.github.com/69a0228a31b647a9cc26104e11638240>
- python39Packages.vcrpy <https://gist.github.com/07a89c1e0cb8643900b74ce1d0fb5f11>
- topydo <https://gist.github.com/ef86fd5b07f3ed289b9cdb820235caf8>
- watson <https://gist.github.com/3e2f16f72821bbba4973827380445443>
