From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onnxruntime: add CUDA support
Date: Sat, 14 Oct 2023 06:37:29 +0000
Message-ID: <260745.c1762666063@nixpkgs.nixlore.dev>
In-Reply-To: <260745@nixpkgs.nixlore.dev>
References: <260745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260745#issuecomment-1762666063
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder could you even build it successfully. I have work on it independently these days in coincidence: https://github.com/Cryolitia/nur-packages/blob/master/pkgs/MaaAssistantArknights/onnxruntime-cuda.nix .Unfortunately, When I tried to build it, it quicekly ran out of all 32 GB memory on my computer. `big-parallel` may need.

Would you like to consider about cudnn: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=python-onnxruntime#n198

Thanks for your hard work with honest.
