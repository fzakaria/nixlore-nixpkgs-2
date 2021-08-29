From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorch: RuntimeError: fft: ATen not compiled with MKL support
Date: Sun, 29 Aug 2021 13:44:41 +0000
Message-ID: <135488.c907794097@nixpkgs.nixlore.dev>
In-Reply-To: <135488@nixpkgs.nixlore.dev>
References: <135488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135488#issuecomment-907794097
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As an example, I have a pypi package that I'd like to nix-ify but it and its test suite rely extensively in torch.fft. My understanding is that overlays would not be appropriate for a derivation inside nixpkgs.

The `pytorch-bin` derivation provides upstream PyTorch rewrapped for Nix and includes MKL.

There are other good reasons to use PyTorch with MKL (e.g. supported for batched GEMM).
