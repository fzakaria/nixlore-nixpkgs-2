From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathematica: add CUDALink support
Date: Wed, 30 Mar 2022 20:23:28 +0000
Message-ID: <164333.c1083588772@nixpkgs.nixlore.dev>
In-Reply-To: <164333@nixpkgs.nixlore.dev>
References: <164333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164333#issuecomment-1083588772
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is helpful or not in this situation, but it may also be worth noting that cudatoolkit includes a "stub" version of `libcuda.so.1`:
https://github.com/NixOS/nixpkgs/blob/48d7f2599cbf83ef0ca996d1bc47be264ef285bd/pkgs/development/python-modules/pytorch/default.nix#L106-L115
