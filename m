From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Mon, 23 Dec 2024 19:02:56 +0000
Message-ID: <197885.c2560172262@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-2560172262
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related issue for packaging the ROCm out-of-tree amdgpu driver: https://github.com/NixOS/nixpkgs/issues/366242

Not needed for single GPU setups, required for infiniband/ROCe clusters, probably required for multi-GPU single node PCIE P2P to work (DMABUF IPC support for mainline appears to be broken).
