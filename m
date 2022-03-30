From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_cudatoolkit=5F11:_cudatoolkit=5F11=5F4_?= =?utf-8?q?=E2=86=92_cudatoolkit=5F11=5F6?=
Date: Wed, 30 Mar 2022 03:02:36 +0000
Message-ID: <165021.c1082571540@nixpkgs.nixlore.dev>
In-Reply-To: <165021@nixpkgs.nixlore.dev>
References: <165021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165021#issuecomment-1082571540
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change broke cudnn, cupy, and every other package that depends on those packages including the much of TensorFlow, PyTorch, and JAX ecosystems. Basically lots of things depend on cudnn. I know mistakes happen but next time please cc @NixOS/cuda-maintainers.

Please follow up with a fix bumping cudatoolkit_11 back down to cudatoolkit_11_5, the latest version that is supported by cudnn_8_3. Otherwise, I'll go ahead and revert tomorrow.
