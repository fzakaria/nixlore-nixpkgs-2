From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_beta: fix optix denoiser
Date: Mon, 05 Jun 2023 17:59:15 +0000
Message-ID: <236122.c1577232496@nixpkgs.nixlore.dev>
In-Reply-To: <236122@nixpkgs.nixlore.dev>
References: <236122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236122#issuecomment-1577232496
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is currently an unrelated bug with blender and CUDA/OptiX: https://forums.developer.nvidia.com/t/regression-535-43-02-breaks-cuda-blender-etc/255092/3

If blender crashes with `invalid pointer` then that includes a work-around.
