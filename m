From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] faiss: use the redistributable cuda
Date: Sat, 01 Apr 2023 08:13:10 +0000
Message-ID: <168380.c1492874441@nixpkgs.nixlore.dev>
In-Reply-To: <168380@nixpkgs.nixlore.dev>
References: <168380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168380#issuecomment-1492874441
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 168380 --extra-nixpkgs-config '{ cudaSupport = true; cudaCapabilities = [ "8.6" ]; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.pytorch-metric-learning
- python310Packages.pytorch-metric-learning.dist

  10 packages built:

- faiss (faissWithCuda ,python310Packages.faiss)
- faiss.demos (faissWithCuda.demos ,python310Packages.faiss.demos)
- nvidia-thrust (nvidia-thrust-cuda)
- nvidia-thrust-intel
- python310Packages.autofaiss
- python310Packages.autofaiss.dist
- python311Packages.autofaiss
- python311Packages.autofaiss.dist
- python311Packages.faiss
- python311Packages.faiss.demos
