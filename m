From: "chekoopa" <chekoopa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python36Packages.scipy: segmentation fault when running tests
Date: Fri, 09 Oct 2020 04:04:04 +0000
Message-ID: <92458.c705955293@nixpkgs.nixlore.dev>
In-Reply-To: <92458@nixpkgs.nixlore.dev>
References: <92458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92458#issuecomment-705955293
X-GitHub-Login: chekoopa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Particular stacktrace is:
```
../cluster/tests/test_vq.py::TestKMean::test_kmeans2_simple <- ../../nix/store/x1vz10qv9ryk4ixiizdyq4mk6awqq168-python3.8-scipy-1.5.2/lib/python3.8/site-packages/scipy/cluster/tests/test_vq.py PASSED [  0%]
../cluster/tests/test_vq.py::TestKMean::test_kmeans2_rank1 <- ../../nix/store/x1vz10qv9ryk4ixiizdyq4mk6awqq168-python3.8-scipy-1.5.2/lib/python3.8/site-packages/scipy/cluster/tests/test_vq.py PASSED [  0%]
../cluster/tests/test_vq.py::TestKMean::test_kmeans2_rank1_2 <- ../../nix/store/x1vz10qv9ryk4ixiizdyq4mk6awqq168-python3.8-scipy-1.5.2/lib/python3.8/site-packages/scipy/cluster/tests/test_vq.py PASSED [  0%]
../cluster/tests/test_vq.py::TestKMean::test_kmeans2_high_dim <- ../../nix/store/x1vz10qv9ryk4ixiizdyq4mk6awqq168-python3.8-scipy-1.5.2/lib/python3.8/site-packages/scipy/cluster/tests/test_vq.py PASSED [  0%]
../cluster/tests/test_vq.py::TestKMean::test_kmeans2_init <- ../../nix/store/x1vz10qv9ryk4ixiizdyq4mk6awqq168-python3.8-scipy-1.5.2/lib/python3.8/site-packages/scipy/cluster/tests/test_vq.py PASSED [  0%]
../cluster/tests/test_vq.py::TestKMean::test_krandinit <- ../../nix/store/x1vz10qv9ryk4ixiizdyq4mk6awqq168-python3.8-scipy-1.5.2/lib/python3.8/site-packages/scipy/cluster/tests/test_vq.py Fatal Python error: Fatal Python error: Segmentation fault

Thread 0x00007ffff7843f40 (most recent call first):
  File "/nix/store/x1vz10qv9ryk4ixiizdyq4mkSegmentation fault

/nix/store/333six1faw9bhccsx9qw5718k6b1wiq2-stdenv-linux/setup: line 1303: 10293 Segmentation fault      (core dumped) /nix/store/wm30fgxfnn26z7z24y1iw64phb3djrq0-python3-3.8.5/bin/python3.8 -c 'import scipy; scipy.test("fast", verbose=10)'
builder for '/nix/store/2xmrj9b9zf4c2wxgknrbyhaw7h58gsry-python3.8-scipy-1.5.2.drv' failed with exit code 139
cannot build derivation '/nix/store/mfqj9l730b1wjhi8yhixj03mhb71va6k-python3-3.8.5-env.drv': 1 dependencies couldn't be built
```
