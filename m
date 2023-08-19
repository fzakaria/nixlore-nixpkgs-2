From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python310Packages.paddlepaddle: init at 2.5.0
Date: Sat, 19 Aug 2023 14:04:19 +0000
Message-ID: <250115.c1684973469@nixpkgs.nixlore.dev>
In-Reply-To: <250115@nixpkgs.nixlore.dev>
References: <250115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250115#issuecomment-1684973469
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to recognize my GeForce RTX3080.
```
❯ python -c "import paddle; paddle.utils.run_check()"
Running verify PaddlePaddle program ...
I0819 22:58:56.524948 390677 interpretercore.cc:237] New Executor is Running.
W0819 22:58:56.525087 390677 gpu_resources.cc:119] Please NOTE: device: 0, GPU Compute Capability: 8.6, Driver API Version: 12.1, Runtime API Version: 11.8
W0819 22:58:56.612347 390677 gpu_resources.cc:149] device: 0, cuDNN Version: 8.9.
I0819 22:59:00.330322 390677 interpreter_util.cc:518] Standalone Executor is Used.
PaddlePaddle works well on 1 GPU.
PaddlePaddle is installed successfully! Let's start deep learning with PaddlePaddle now.
```
