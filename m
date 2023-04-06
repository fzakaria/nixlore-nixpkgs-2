From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Thu, 06 Apr 2023 21:31:07 +0000
Message-ID: <224927.c1499652811@nixpkgs.nixlore.dev>
In-Reply-To: <224927@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#issuecomment-1499652811
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given PyTorch's sensitivity to the CUDA version, would it make sense to make it configurable there?

It is, one can always `torch.override { cudaPackages = cudaPackages_11_7; }`
We just want to have a working and up-to-date default, which is also what we build [binary cache](https://app.cachix.org/cache/cuda-maintainers) for
