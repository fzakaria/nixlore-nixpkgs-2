From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cudaPackages: bump default cudaPackages_11_7 -> cudaPackages_11_8
Date: Fri, 14 Apr 2023 15:20:03 +0000
Message-ID: <224927.c1508780343@nixpkgs.nixlore.dev>
In-Reply-To: <224927@nixpkgs.nixlore.dev>
References: <224927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224927#issuecomment-1508780343
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was not previously aware of the -allow-unsupported-compiler flag in nvcc.

It's there but we don't use it because when we've tried that with gcc12, nvcc came back with new and more obscure errors.
> cuda-samples

Seems like it ignores CMAKE_CUDA_HOST_COMPILER too and uses whatever comes from the (wrong) stdenv

> nvidia_driver

Also note https://github.com/NixOS/nixpkgs/issues/224290
