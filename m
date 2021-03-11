From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturinBuildHook: specify python interpreter
Date: Thu, 11 Mar 2021 23:59:35 +0000
Message-ID: <116001.c797133699@nixpkgs.nixlore.dev>
In-Reply-To: <116001@nixpkgs.nixlore.dev>
References: <116001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116001#issuecomment-797133699
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116001` at 060c68e6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build (new failures):

- python38Packages.qiskit-aer <https://gist.github.com/38c71d91c54baf51c2816e140907185d>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/bb77f4fad591dcc0a01f834b06413aa4>
- python38Packages.qiskit-ignis <https://gist.github.com/2f51a525b97db7658cafdce1e117d417>
- python38Packages.qiskit-terra <https://gist.github.com/5fd0a17ae748fd9efe10e586d3d6ec43>
- python39Packages.qiskit-aer <https://gist.github.com/090a0f40bcf04cb812098ac2373fb9a6>
- python39Packages.qiskit-ignis <https://gist.github.com/2b3762afe449bdaf7a53d27dce65a755>
- python39Packages.qiskit-terra <https://gist.github.com/a63f7e6bc004c21ca13179a19d6d65cf>

  10 packages skipped due to time constraints:

- python38Packages.fastapi
- python38Packages.johnnycanencrypt
- python38Packages.qiskit
- python38Packages.qiskit-aqua
- python38Packages.tumpa
- python39Packages.adblock
- python39Packages.qiskit
- python39Packages.qiskit-aqua
- python39Packages.qiskit-ibmq-provider
- python39Packages.starlette

  15 packages built successfully:

- python38Packages.adblock <https://gist.github.com/70b5735c35d90675c5017a7ae4e9aeec>
- python38Packages.fastdiff <https://gist.github.com/63b076534ed7c5224dcb60458c3a161f>
- python38Packages.graphene <https://gist.github.com/9624cff158f1a7a011d18a8fd5ec0c83>
- python38Packages.retworkx <https://gist.github.com/447a4e277911dc1fed5a70a4cd89911f>
- python38Packages.snapshottest <https://gist.github.com/3ef30fc1d4ce3db945bfcde491e5b72c>
- python38Packages.starlette <https://gist.github.com/c065fcf66acaf0591343ba5eab1de9e7>
- python38Packages.wasmer <https://gist.github.com/0c1e3acc5934cc8039f8a2fd2d911571>
- python39Packages.fastdiff <https://gist.github.com/accc304b9f2e79293f5f3725efaf1fdb>
- python39Packages.graphene <https://gist.github.com/55a5f8136027188b41432ca9bc9c09ed>
- python39Packages.johnnycanencrypt <https://gist.github.com/605fc5fd8109c037c0342706565095cc>
- python39Packages.retworkx <https://gist.github.com/eec148981b44099ee9408c0a2f3dfc55>
- python39Packages.snapshottest <https://gist.github.com/b25f3a48e07e16e016794afffb3857df>
- python39Packages.tumpa <https://gist.github.com/3e36757c5dec0fe59d82417fdaf57157>
- python39Packages.wasmer <https://gist.github.com/cda543e61b1610f9488cfcc1cca50352>
- qutebrowser <https://gist.github.com/d697198b1bee517c31401e50e9b7f149>

--------

Result of `nixpkgs-review pr 116001` at 060c68e6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages skipped due to time constraints:

- python39Packages.adblock
- python39Packages.johnnycanencrypt
- python39Packages.qiskit
- python39Packages.qiskit-aqua
- python39Packages.tumpa

  27 packages built successfully:

- python38Packages.adblock <https://gist.github.com/fcd560eccf36b63f0e5fc863bc6c07b2>
- python38Packages.fastapi <https://gist.github.com/246de44dbffe0f0ec95299d79aa1e5ff>
- python38Packages.fastdiff <https://gist.github.com/7519ca3b084b2eda3532cac22d07e190>
- python38Packages.graphene <https://gist.github.com/1e8be83d7b0d0bed7a121ead24978d0f>
- python38Packages.johnnycanencrypt <https://gist.github.com/c0ea79cd6a3c7d2510e012037263cc0d>
- python38Packages.qiskit <https://gist.github.com/7ff34973891be94020ffd1da114593e6>
- python38Packages.qiskit-aer <https://gist.github.com/e67756aad71fe597416ac51a1e26c30e>
- python38Packages.qiskit-aqua <https://gist.github.com/454fbba56672db78447443b0fac231b6>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/80845d0ac996abf2f444b237383401cc>
- python38Packages.qiskit-ignis <https://gist.github.com/3c387337894e4e18e00f0f0857671469>
- python38Packages.qiskit-terra <https://gist.github.com/ef384b9b5900c2852de0b269cc95f122>
- python38Packages.retworkx <https://gist.github.com/d4bd9ac91971a759bea1406b07ebdab7>
- python38Packages.snapshottest <https://gist.github.com/36eb3ea00a0497f97bbf45b4e8c0f528>
- python38Packages.starlette <https://gist.github.com/7aae7e006355a8ec23d5d81401ae68ce>
- python38Packages.tumpa <https://gist.github.com/219a7cec095c755e44303b52f7fe440c>
- python38Packages.wasmer <https://gist.github.com/b635e59fa4ef26568542f0629518304a>
- python39Packages.fastdiff <https://gist.github.com/62f2cf58bbb61cff2f045b65e2b562c3>
- python39Packages.graphene <https://gist.github.com/4ad144daa3922bfe116e6f875783eba8>
- python39Packages.qiskit-aer <https://gist.github.com/74a40f2e0fd655e66d8591359146f57d>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/f8599ae3d422fe1fe3063c9b7a57cbda>
- python39Packages.qiskit-ignis <https://gist.github.com/de1350b6172e44f11a788f72ca840480>
- python39Packages.qiskit-terra <https://gist.github.com/e4fd14504a246043c3d2007cd5c0e3f1>
- python39Packages.retworkx <https://gist.github.com/b0cf1d19127a25912d0aef11b8948f24>
- python39Packages.snapshottest <https://gist.github.com/e924b742c6e86811bf244a8672e51d8b>
- python39Packages.starlette <https://gist.github.com/f4b7c1ae69d9d7a708628aaa7bbf33d8>
- python39Packages.wasmer <https://gist.github.com/ceace331b49de23a1265c3d1016f5bfd>
- qutebrowser <https://gist.github.com/1dbd8b766527a7aa5ae63ee661a80b25>
