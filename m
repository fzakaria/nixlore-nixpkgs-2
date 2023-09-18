From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.tensorflow: 2.11.1 -> 2.13.0
Date: Mon, 18 Sep 2023 10:40:41 +0000
Message-ID: <254362.c1723155724@nixpkgs.nixlore.dev>
In-Reply-To: <254362@nixpkgs.nixlore.dev>
References: <254362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254362#issuecomment-1723155724
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on aarch64-darwin
```
tensorflow> [16,170 / 17,407] Compiling tensorflow/core/kernels/cwise_op_div.cc; 1339s processwrapper-sandbox ... (8 actions, 7 running)
tensorflow> ERROR: /private/tmp/nix-build-tensorflow-2.13.0.drv-0/source/tensorflow/BUILD:1134:21: declared output 'tensorflow/libtensorflow_framework.2.dylib' is a dangling symbolic link
tensorflow> ERROR: /private/tmp/nix-build-tensorflow-2.13.0.drv-0/source/tensorflow/BUILD:1134:21: Executing genrule //tensorflow:libtensorflow_framework.2.dylib_sym failed: not all outputs were created or valid
```
I think this issue is related, but I'm not sure how to fix it.
https://github.com/tensorflow/tensorflow/issues/61398
