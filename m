From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorboard: 2.11.0 -> 2.13.0
Date: Fri, 28 Apr 2023 16:00:42 +0000
Message-ID: <227957.c1527773640@nixpkgs.nixlore.dev>
In-Reply-To: <227957@nixpkgs.nixlore.dev>
References: <227957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227957#issuecomment-1527773640
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* imgaug: segfault
* persim: broken on master according to hydra
* hickle: unrelated
* fn: unrelated
* pyemd: unrelated
* jmp: unrelated
* scikit-misc: unrelated
* pims: unrelated
* kmapper: unrelated
* pyvista: unrelated
* apache-beam: unrelated
* networkx: unrelated
* scikit-optimize: failing on master according to hydra
* tensorflow(-gpu): [unclear what attribute this corresponds to](https://search.nixos.org/packages?channel=unstable&from=0&size=50&buckets=%7B%22package_attr_set%22%3A%5B%22No%20package%20set%22%5D%2C%22package_license_set%22%3A%5B%5D%2C%22package_maintainers_set%22%3A%5B%5D%2C%22package_platforms%22%3A%5B%5D%7D&sort=relevance&type=packages&query=tensorflow)(?), failure appears to be unrelated
* pytensor: unrelated
* python3.10-tensorflow-2.11.1: `Could not find a version that satisfies the requirement tensorboard<2.12,>=2.11`
* skrl: unrelated
* slicer: unrelated
* skorch: unrelated
* accelerate: unrelated
* tiny-cuda-nn: unrelated
* numpyro: unrelated
* timm: unrelated
* torchinfo: unrelated
* flammkuchen: unrelated
* apptools: appears unrelated, but build is passing on master according to hydra
* mayavi: segfault
* python3.10-tensorflow-2.11.1: `Could not find a version that satisfies the requirement tensorboard<2.12,>=2.11`
* torch: unrelated
* cvxpy: unrelated
