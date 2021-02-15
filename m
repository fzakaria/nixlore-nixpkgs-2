From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uvloop: 0.15.0 -> 0.15.1
Date: Mon, 15 Feb 2021 18:37:25 +0000
Message-ID: <113219.c779392297@nixpkgs.nixlore.dev>
In-Reply-To: <113219@nixpkgs.nixlore.dev>
References: <113219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113219#issuecomment-779392297
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113219` at 06b323d4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  32 packages failed to build:

- aiodnsbrute <https://gist.github.com/80cd6785c000f89a74157278caeaf211>
- datasette <https://gist.github.com/d2756962fa6a4031af986871ee0f8f4b> (python38Packages.datasette)
- google-music-scripts <https://gist.github.com/24f500ba61b53ee9d48745e0f35fba7d>
- home-assistant <https://gist.github.com/f363d247c13f2fa5ea5c26fa076d092c>
- mtprotoproxy <https://gist.github.com/8db30f176e59aa1badca7d5efa69c4cb>
- python38Packages.PyRMVtransport <https://gist.github.com/39ee8b275e8b1abe1d378b2ab2c10b89>
- python38Packages.aioextensions <https://gist.github.com/5fe3460fff3125bfc6dfe3f46ab924c2>
- python38Packages.aiorun <https://gist.github.com/7644c327393ae489a447d445d93565bf>
- python38Packages.anyio <https://gist.github.com/00b1a81804745d33f6c34e60d23cb4d7>
- python38Packages.asyncpg <https://gist.github.com/345cfb01f42080bc9f616a67683c015f>
- python38Packages.axis <https://gist.github.com/fc44bd780c0b5d91786280cb2279349f>
- python38Packages.databases <https://gist.github.com/a7a9c4c7cd314c1a2796c824786009fe>
- python38Packages.entrance <https://gist.github.com/3f4455181b3ad6a1e80e359f15c427eb>
- python38Packages.entrance-with-router-features <https://gist.github.com/edb4ab1f985c9c9f8aa57864485fda98>
- python38Packages.fastapi <https://gist.github.com/6ff56a9a845b56661704c7a6f2fc2ed6>
- python38Packages.google-music <https://gist.github.com/d8f8110c7f9647a5f2725ed68c0cf93b>
- python38Packages.httpcore <https://gist.github.com/a982d345811f808ced2d9b91c6160e8d>
- python38Packages.httpx <https://gist.github.com/ededa21b6f349d2b0a977c549382f27a>
- python38Packages.ircrobots <https://gist.github.com/917f1bb8bdcd782a42589ed953319630>
- python38Packages.orm <https://gist.github.com/9158bbd9553b9ab9ed1fa402ca276b5d>
- python38Packages.pproxy <https://gist.github.com/49da000641b04e1087d51fc0b5c1b9bf>
- python38Packages.qiskit <https://gist.github.com/eb7cfa848560d12d5be065b2edf172ef>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/b12d5130bbf037a7e65d7b9e1a8c4edb>
- python38Packages.respx <https://gist.github.com/d30cecc8af546e5048e3392406f8a75d>
- python38Packages.sanic <https://gist.github.com/5bd4df912100297e47aaf376896be6d1>
- python38Packages.sanic-auth <https://gist.github.com/96aaf9b584faf8333851505e5568b472>
- python38Packages.slack-sdk <https://gist.github.com/fb5978d81771aed22b119edf324e089f>
- python38Packages.starlette <https://gist.github.com/e6b3659a216074afd979bbec01bf198f>
- python38Packages.uvicorn <https://gist.github.com/7f1934facbbcca2eb8e94a3f939b3b0d>
- python38Packages.uvloop <https://gist.github.com/3714e8a66d41329399e41118608703e5>
- sourcehut.listssrht <https://gist.github.com/57f81bc97348e552826ed8514e58cacb>
- theharvester <https://gist.github.com/b707e4710ac7f28c2c062b478d59eb3c>

  37 packages built:

- python37Packages.PyRMVtransport <https://gist.github.com/9c0adf751ad54e2c9cc2e98c6be4cc0c>
- python37Packages.aioextensions <https://gist.github.com/9ee1276063e91cb2b981a73c28357414>
- python37Packages.aiorun <https://gist.github.com/7e54f6b02efb8164603f4ba74ff7f72a>
- python37Packages.anyio <https://gist.github.com/1d76ecd1c3670da0b9378c53be3119df>
- python37Packages.asyncpg <https://gist.github.com/877170c469fb6eafa7cae93084299755>
- python37Packages.axis <https://gist.github.com/2b8ce527507ef65f997303618e8636c1>
- python37Packages.databases <https://gist.github.com/f8111d4eb5460b4fe4a016aea4e0df6d>
- python37Packages.datasette <https://gist.github.com/dffcd0d6ae4684034b25a5bebbe57e5c>
- python37Packages.entrance <https://gist.github.com/d74325733a3a31e83f8451cc8e693237>
- python37Packages.entrance-with-router-features <https://gist.github.com/5db58af062262dc22642bdb329aa1f42>
- python37Packages.fastapi <https://gist.github.com/941c38170b72c43bd277f26218b6f248>
- python37Packages.google-music <https://gist.github.com/16c32179afaf6d7a8d9839d07dac0a29>
- python37Packages.httpcore <https://gist.github.com/d283b166ceed560c02ee094adf69d83a>
- python37Packages.httpx <https://gist.github.com/34f417345608417355f7f1eb73f31fd5>
- python37Packages.ircrobots <https://gist.github.com/4a55de76d0be28af2d71569c140a461e>
- python37Packages.orm <https://gist.github.com/47119dc1fb3c7e16e3aa3f0fc854bfb6>
- python37Packages.pproxy <https://gist.github.com/bf55ab0059ae0cf04782469391fb6d1b>
- python37Packages.qiskit <https://gist.github.com/64916e1a9ebb6579fdd258d288beb70c>
- python37Packages.qiskit-ibmq-provider <https://gist.github.com/2864c6b20df963a9dab3838a1eaa73d5>
- python37Packages.respx <https://gist.github.com/3f09c439c5a38e61b4b5d4e1e140eac2>
- python37Packages.sanic <https://gist.github.com/9318755b62a3337cbaa4131dac8335a6>
- python37Packages.sanic-auth <https://gist.github.com/d6b5d5d925195a3666b021a5307ac267>
- python37Packages.slack-sdk <https://gist.github.com/a688c27d798f489c60adef9935faac96>
- python37Packages.starlette <https://gist.github.com/b21933843931cbad4e535a9cd5dc71a1>
- python37Packages.uvicorn <https://gist.github.com/931be705620c1f93a6dedbdabbf1d33f>
- python37Packages.uvloop <https://gist.github.com/54c1bfac753150d5c2ae9fc2ef15c43d>
- python39Packages.aioextensions <https://gist.github.com/5d3dc976cf32b2f257054b0a03d7db25>
- python39Packages.aiorun <https://gist.github.com/96ad7a682175fd692e8d25c21192d1f1>
- python39Packages.asyncpg <https://gist.github.com/60ae56e9b20e09420e55a84edbb2e67f>
- python39Packages.databases <https://gist.github.com/13b994175a6455992eb8887ecc1e657b>
- python39Packages.httpcore <https://gist.github.com/654725d0d8f2dcbbd3462af2096df873>
- python39Packages.orm <https://gist.github.com/52cd24b0aa271459fc3847832c7f27d1>
- python39Packages.pproxy <https://gist.github.com/c4a75530f64df9543d655995b63e4408>
- python39Packages.slack-sdk <https://gist.github.com/52ae6864ad107f8f70f52dd4cee43b4e>
- python39Packages.starlette <https://gist.github.com/0f411884f33301a9f61cab93af726dcc>
- python39Packages.uvicorn <https://gist.github.com/6f55b1f8ca1ec354e1d08849b295f1f4>
- python39Packages.uvloop <https://gist.github.com/1a764e72a0df108b20a07bb27922a8f3>
