From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.arrow: 1.0.3 -> 1.1.0
Date: Sun, 02 May 2021 10:16:31 +0000
Message-ID: <121481.c830784705@nixpkgs.nixlore.dev>
In-Reply-To: <121481@nixpkgs.nixlore.dev>
References: <121481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121481#issuecomment-830784705
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121481` at ae70ea32 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  75 packages marked as broken and skipped:

- bareos
- belle-sip
- bonfire
- cassandra_2_1
- cassandra_2_2
- cvc4
- expliot
- haskellPackages.linearEqSolver
- haskellPackages.sbv
- impressive
- ...

  9 packages failed to build:

- backblaze-b2 <https://gist.github.com/8a5f37a197e1c99e2f3060db1ece674d>
- oci-cli <https://gist.github.com/60bdc84275ae29b7d516a66dcb925f51>
- python38Packages.ics <https://gist.github.com/f8a4b0c66a66bf026360e49e4158e30c>
- python38Packages.ledgerwallet <https://gist.github.com/c4796c016df8f430331b752f584220a8>
- python38Packages.qiskit <https://gist.github.com/d7a3ebf35ef1def71e44b4fa07bb386a>
- python39Packages.ics <https://gist.github.com/2308051fbcb3fab72aaf7eed742d57ae>
- python39Packages.ledgerwallet <https://gist.github.com/3d713159fc804447ec686899375001d0>
- python39Packages.qiskit <https://gist.github.com/4f0af2031be7402266a8243d55677861>
- python39Packages.rainbowstream <https://gist.github.com/250cc8a2547f4cce028f925ed0a1a63c>

  948 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- alloy4
- antlr
- antlr3 (antlr3_5)
- ...

  72 packages built successfully:

- black (python38Packages.black)
- buku
- cookiecutter (python38Packages.cookiecutter)
- duplicity
- gnome-passwordsafe
- python38Packages.afdko
- python38Packages.aiohttp
- python38Packages.aiohttp-cors
- python38Packages.arrow
- python38Packages.b2sdk
- python38Packages.booleanoperations
- python38Packages.brotlipy
- python38Packages.construct
- python38Packages.defcon
- python38Packages.django-q
- python38Packages.flask-admin
- python38Packages.fontmath
- python38Packages.fontparts
- python38Packages.fontpens
- python38Packages.fonttools
- python38Packages.httpbin
- python38Packages.hyperkitty
- python38Packages.inform
- python38Packages.jinja2_time
- python38Packages.mutatormath
- python38Packages.nestedtext
- python38Packages.nototools
- python38Packages.pproxy
- python38Packages.psautohint
- python38Packages.pykeepass
- python38Packages.pytenable
- python38Packages.pytest-httpbin
- python38Packages.pytest-vcr
- python38Packages.python-miio
- python38Packages.qiskit-ibmq-provider
- python38Packages.rainbowstream
- python38Packages.restfly
- python38Packages.snapcast
- python38Packages.stravalib
- trezorctl (python38Packages.trezor)
- python38Packages.ufoprocessor
- python38Packages.uvloop
- python38Packages.vcrpy
- python39Packages.aiohttp
- python39Packages.arrow
- python39Packages.b2sdk
- python39Packages.brotlipy
- python39Packages.construct
- python39Packages.cookiecutter
- python39Packages.django-q
- python39Packages.flask-admin
- python39Packages.httpbin
- python39Packages.hyperkitty
- python39Packages.inform
- python39Packages.jinja2_time
- python39Packages.nestedtext
- python39Packages.pproxy
- python39Packages.pykeepass
- python39Packages.pytenable
- python39Packages.pytest-httpbin
- python39Packages.pytest-vcr
- python39Packages.python-miio
- python39Packages.qiskit-ibmq-provider
- python39Packages.restfly
- python39Packages.snapcast
- python39Packages.stravalib
- python39Packages.trezor
- python39Packages.uvloop
- python39Packages.vcrpy
- rapid-photo-downloader
- topydo
- watson

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 121481` at ae70ea32 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  40 packages marked as broken and skipped:

- bareos
- bonfire
- cassandra_2_1
- cassandra_2_2
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- impressive
- linuxPackages-libre.virtualbox
- ...

  7 packages failed to build:

- backblaze-b2 <https://gist.github.com/5717b15227ea1389054686ea34b2d758>
- oci-cli <https://gist.github.com/e5cd3b9adead1110da9fba8bd6693ad4>
- python38Packages.ics <https://gist.github.com/6d06cf2b80c507489c75e00b3942d853>
- python38Packages.ledgerwallet <https://gist.github.com/f554088d3c5ffc7ae3612f0ddc8bd0c1>
- python39Packages.ics <https://gist.github.com/301080114d6708979d457ac0edf1ae0a>
- python39Packages.ledgerwallet <https://gist.github.com/43ba4a7f5880efbd82fc9ab25f52ad08>
- python39Packages.rainbowstream <https://gist.github.com/33adeb9b6c81ca7cbb5119f50dea220a>

  1035 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- alloy4
- antlr
- antlr3 (antlr3_5)
- ...

  74 packages built successfully:

- black (python38Packages.black)
- buku
- cookiecutter (python38Packages.cookiecutter)
- duplicity
- gnome-passwordsafe
- python38Packages.afdko
- python38Packages.aiohttp
- python38Packages.aiohttp-cors
- python38Packages.arrow
- python38Packages.b2sdk
- python38Packages.booleanoperations
- python38Packages.brotlipy
- python38Packages.construct
- python38Packages.defcon
- python38Packages.django-q
- python38Packages.flask-admin
- python38Packages.fontmath
- python38Packages.fontparts
- python38Packages.fontpens
- python38Packages.fonttools
- python38Packages.httpbin
- python38Packages.hyperkitty
- python38Packages.inform
- python38Packages.jinja2_time
- python38Packages.mutatormath
- python38Packages.nestedtext
- python38Packages.nototools
- python38Packages.pproxy
- python38Packages.psautohint
- python38Packages.pykeepass
- python38Packages.pytenable
- python38Packages.pytest-httpbin
- python38Packages.pytest-vcr
- python38Packages.python-miio
- python38Packages.qiskit
- python38Packages.qiskit-ibmq-provider
- python38Packages.rainbowstream
- python38Packages.restfly
- python38Packages.snapcast
- python38Packages.stravalib
- trezorctl (python38Packages.trezor)
- python38Packages.ufoprocessor
- python38Packages.uvloop
- python38Packages.vcrpy
- python39Packages.aiohttp
- python39Packages.arrow
- python39Packages.b2sdk
- python39Packages.brotlipy
- python39Packages.construct
- python39Packages.cookiecutter
- python39Packages.django-q
- python39Packages.flask-admin
- python39Packages.httpbin
- python39Packages.hyperkitty
- python39Packages.inform
- python39Packages.jinja2_time
- python39Packages.nestedtext
- python39Packages.pproxy
- python39Packages.pykeepass
- python39Packages.pytenable
- python39Packages.pytest-httpbin
- python39Packages.pytest-vcr
- python39Packages.python-miio
- python39Packages.qiskit
- python39Packages.qiskit-ibmq-provider
- python39Packages.restfly
- python39Packages.snapcast
- python39Packages.stravalib
- python39Packages.trezor
- python39Packages.uvloop
- python39Packages.vcrpy
- rapid-photo-downloader
- topydo
- watson

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
