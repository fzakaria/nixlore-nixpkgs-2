From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturin: 0.9.1 -> 0.9.3
Date: Wed, 17 Feb 2021 14:07:01 +0000
Message-ID: <113399.c780579806@nixpkgs.nixlore.dev>
In-Reply-To: <113399@nixpkgs.nixlore.dev>
References: <113399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113399#issuecomment-780579806
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113399` at a623c1e7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-aqua
- python39Packages.qiskit-ignis

  14 packages failed to build:

- python37Packages.qiskit <https://gist.github.com/a1a5bd0cea71406c2a24c8d7ebd73912>
- python37Packages.qiskit-aer <https://gist.github.com/26d87adba5977136e2470f1235eea198>
- python37Packages.qiskit-aqua <https://gist.github.com/243c521c889d313b73c25b8a9c0cba0b>
- python37Packages.qiskit-ibmq-provider <https://gist.github.com/8dc11f0d6bed0450ac57461805d60205>
- python37Packages.qiskit-ignis <https://gist.github.com/12bc0528e98bd3a7025159fac315bd58>
- python37Packages.qiskit-terra <https://gist.github.com/a994a8a90ba93e30bbd9e8adc50e46d8>
- python38Packages.qiskit <https://gist.github.com/2364263a8c646ea9c1195a0f246dfefa>
- python38Packages.qiskit-aer <https://gist.github.com/7aacb08d49eed77437cde4fc5c1eea39>
- python38Packages.qiskit-aqua <https://gist.github.com/d4d8b1c311ff9a3306b11a7c0171f873>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/eee8664647a0d4dbc4a327d4f7d8c9ef>
- python38Packages.qiskit-ignis <https://gist.github.com/1f8e7058fd3be1e042abb751c29aa220>
- python38Packages.qiskit-terra <https://gist.github.com/1eac8952ea462bea62800fee2ae06cb1>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/123264ccfeaf178073b6d962dc03a0b8>
- python39Packages.qiskit-terra <https://gist.github.com/41ca921f9ea796089d200fdc13be7bad>

  28 packages built:

- maturin <https://gist.github.com/27aaa2178d4a9f044aa9ffd478fc375e>
- python37Packages.fastapi <https://gist.github.com/9c9e427380ce43c14c4f0bfae40f4031>
- python37Packages.fastdiff <https://gist.github.com/27a989332bf7fd035b7b3744b30787c5>
- python37Packages.graphene <https://gist.github.com/330663b06fff53646b681a59d1f4a542>
- python37Packages.johnnycanencrypt <https://gist.github.com/7c3aa130e7b63998617b800dc2e98161>
- python37Packages.retworkx <https://gist.github.com/06deec85149407715d155957fd0b3ded>
- python37Packages.snapshottest <https://gist.github.com/01bb58e23a8c1d025592769cff285882>
- python37Packages.starlette <https://gist.github.com/b74d0c92a92bb305c09e9b9caa415d5b>
- python37Packages.tumpa <https://gist.github.com/cf110824e92773e04f80647b041cf8e9>
- python37Packages.wasmer <https://gist.github.com/11f9878ab77940287736c21cacde3194>
- python38Packages.fastapi <https://gist.github.com/d1ed89df601c517bbd8fa01160ff342b>
- python38Packages.fastdiff <https://gist.github.com/080a8c167bf13d71e74c8f0e9c3327d4>
- python38Packages.graphene <https://gist.github.com/28b1b71eb419844637dfa69dfaba1c5e>
- python38Packages.johnnycanencrypt <https://gist.github.com/97db771a1d5ddb46f82237aaf875657d>
- python38Packages.retworkx <https://gist.github.com/0379d9b7a86280cf2729127779c5de87>
- python38Packages.snapshottest <https://gist.github.com/d1ed1ed7b8a2ce6f8934b2896ca0a636>
- python38Packages.starlette <https://gist.github.com/731397e104a607d4a4ddb846e6d2243d>
- python38Packages.tumpa <https://gist.github.com/55a669eb7934adf8574496c5c94d489a>
- python38Packages.wasmer <https://gist.github.com/055f0614eaf2eda7926c9923395b0d4d>
- python39Packages.fastdiff <https://gist.github.com/05d0aa29f24f6446fb4b4a5d8e39976f>
- python39Packages.graphene <https://gist.github.com/896610f0751ac1879ee7ef8b82361d2c>
- python39Packages.johnnycanencrypt <https://gist.github.com/2afc5612db148edcb0c98236537fbafa>
- python39Packages.retworkx <https://gist.github.com/8a5dcad775c11c5c87ddfa342bd5c294>
- python39Packages.snapshottest <https://gist.github.com/2a4caec4ff3e4595eadc1e1ca917836f>
- python39Packages.starlette <https://gist.github.com/8022691fc8d784a45bfeca445a600ea3>
- python39Packages.tumpa <https://gist.github.com/8a4d0aec5b61f1358462713020ccf768>
- python39Packages.wasmer <https://gist.github.com/e458b598da05a2045b5308c89cd2cead>
- qutebrowser <https://gist.github.com/62f0cf90457ded0007bb80be927a52d3>

--------

Result of `nixpkgs-review pr 113399` at a623c1e7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-aqua
- python39Packages.qiskit-ignis

  2 packages failed to build:

- python39Packages.qiskit-ibmq-provider <https://gist.github.com/0e59d7bf184e196150b00f8b1798c9e5>
- python39Packages.qiskit-terra <https://gist.github.com/0f5a18a8e77f153da1ad752471dd256a>

  40 packages built:

- maturin <https://gist.github.com/3b21e92b2008c96bcf1ef14d455f1810>
- python37Packages.fastapi <https://gist.github.com/496fbd290be2c76eeebc0879035dd740>
- python37Packages.fastdiff <https://gist.github.com/5f31738cb24b62ed3d3b6a5def2bbae1>
- python37Packages.graphene <https://gist.github.com/ce90cbdd4faa54924d717f6c806e229a>
- python37Packages.johnnycanencrypt <https://gist.github.com/231b6c15f074f2ac371ebd535d5a377b>
- python37Packages.qiskit <https://gist.github.com/78406f096b02e56c63f55b3f55cb1c87>
- python37Packages.qiskit-aer <https://gist.github.com/f4fcb18a00f59b67207c276d422889b8>
- python37Packages.qiskit-aqua <https://gist.github.com/5b923e4a99f16b144a7bfa8cb8388974>
- python37Packages.qiskit-ibmq-provider <https://gist.github.com/035daa2f516733d208099b0e5df7c11d>
- python37Packages.qiskit-ignis <https://gist.github.com/1588ce8afb0f9346d37963aed0a838f3>
- python37Packages.qiskit-terra <https://gist.github.com/0eac8740eb2f64dc195f1f0102f6f79b>
- python37Packages.retworkx <https://gist.github.com/65ecc0ba79696d9945ed3f881ea8d951>
- python37Packages.snapshottest <https://gist.github.com/5bfdca5a469ed7f9cecbc435e74f75e0>
- python37Packages.starlette <https://gist.github.com/bcf14bef2f7b51cfcb49a1b9813ea39c>
- python37Packages.tumpa <https://gist.github.com/5683c532500be82e3e07325ee15709a7>
- python37Packages.wasmer <https://gist.github.com/cdccc4c5ebda776a137a038d31b37dc7>
- python38Packages.fastapi <https://gist.github.com/2c7c92cc52d4f9685e76d62cc81d4c2c>
- python38Packages.fastdiff <https://gist.github.com/f43eb3f1c8844e297ffcf1bef0240bd5>
- python38Packages.graphene <https://gist.github.com/3c919bf7a498047bdbc6fc00e71bafe6>
- python38Packages.johnnycanencrypt <https://gist.github.com/6ba1bfcf517da2fea9d8604945404640>
- python38Packages.qiskit <https://gist.github.com/086fa327ead151e0b6f138ba378e399f>
- python38Packages.qiskit-aer <https://gist.github.com/f69eb984e3abdf4c18aa2cd837eba3a7>
- python38Packages.qiskit-aqua <https://gist.github.com/c0982d21771ba82cf8c2d9732894dacb>
- python38Packages.qiskit-ibmq-provider <https://gist.github.com/82a33eba821766a5f659db466795047c>
- python38Packages.qiskit-ignis <https://gist.github.com/d8c7b05a3f701f80b34e9004ba574482>
- python38Packages.qiskit-terra <https://gist.github.com/ffe0402fb949387c0d89e54e250cf0de>
- python38Packages.retworkx <https://gist.github.com/c8c44872aed6628be204f060d83ae280>
- python38Packages.snapshottest <https://gist.github.com/7f0aef4e97c3655ada6ec77a3755c11a>
- python38Packages.starlette <https://gist.github.com/e6c80eb27a897635f9b07c19cce8d3ae>
- python38Packages.tumpa <https://gist.github.com/0b05d0ae5f54245b953c17b309b78d13>
- python38Packages.wasmer <https://gist.github.com/8d720c7c90dbf68878c79b9d25fcfed0>
- python39Packages.fastdiff <https://gist.github.com/5d3b3d711f73f026509c4be2accce13a>
- python39Packages.graphene <https://gist.github.com/0d15ad7f5e38c3cecc6c02d0eeba2a8d>
- python39Packages.johnnycanencrypt <https://gist.github.com/a7040ee6afcac59a6647390482d3603a>
- python39Packages.retworkx <https://gist.github.com/f56d5bc3fbff7c311a9faed5df630afd>
- python39Packages.snapshottest <https://gist.github.com/b7406d1a59752133300eebda2c526b6f>
- python39Packages.starlette <https://gist.github.com/caa00a50c190d81551f50ab2357599c3>
- python39Packages.tumpa <https://gist.github.com/2c06da1d894600c46c1434b7b7390a24>
- python39Packages.wasmer <https://gist.github.com/2ba9260369870e5051e5bb2051c4db8f>
- qutebrowser <https://gist.github.com/3bffe69514cbcb172b303b0362df3584>
