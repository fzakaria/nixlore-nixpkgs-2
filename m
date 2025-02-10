From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dynamic Magma with `cudaSupport`
Date: Mon, 10 Feb 2025 22:28:48 +0000
Message-ID: <239237.c2649398035@nixpkgs.nixlore.dev>
In-Reply-To: <239237@nixpkgs.nixlore.dev>
References: <239237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239237#issuecomment-2649398035
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> reference [pytorch/pytorch#39968](https://github.com/pytorch/pytorch/issues/39968)

https://github.com/pytorch/pytorch/issues/39968#issuecomment-916381552 mentions that CUDA 11.4.2 introduced option `--host-linker-script` meaning we could come up with our own linker script that puts sections closer together, but this requires some advanced linker script wizardry
