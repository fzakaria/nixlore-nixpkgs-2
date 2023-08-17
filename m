From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python310Packages.paddleocr: init
Date: Thu, 17 Aug 2023 08:27:45 +0000
Message-ID: <249297.c1681856829@nixpkgs.nixlore.dev>
In-Reply-To: <249297@nixpkgs.nixlore.dev>
References: <249297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249297#issuecomment-1681856829
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also [been trying to](https://github.com/Avaq/nixpkgs/compare/avaq/paddleocr...avaq/paddle-gpu) add CUDA support to paddlepaddle, but I don't really know what I'm doing and need some help.

I'm running into `error: auto-patchelf could not satisfy dependency libcudart.so.11.0 wanted by /nix/store/iw4risvq6n70c14wc8qmcam963chysm3-python3.10-paddlepaddle_gpu-2.5.0/lib/python3.10/site-packages/paddle/fluid/libpaddle.so`. I've looked at other python packages that respond to `nixpkgs.config.cudaSupport`, but each seem to respond in their own unique way. I also can't really find any resources to guide me.
