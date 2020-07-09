From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Blender OpenCL GPU acceleration?
Date: Thu, 09 Jul 2020 07:42:04 +0000
Message-ID: <92219.c655962214@nixpkgs.nixlore.dev>
In-Reply-To: <92219@nixpkgs.nixlore.dev>
References: <92219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92219#issuecomment-655962214
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @danieldk With ROCm 3.5 this is much more bearable since we now need 1 rather than 3 builds of LLVM+clang. Still it is currently a 6+ hour build for CI (cachix makes this only a couple minutes for most daily rebuilds). Do you think the folks tending to the main nixpkgs hydra would be okay with that?

For everything (including PyTorch, Tensorflow, etc.) or just the ROCm stack? CI here is GitHub Actions, right?

I think it would already help if the core ROCm libraries are in `nixpkgs` for use cases like this issue. Since ROCm is the only fully open source stack that has the potential to compete with CUDA. IMO it would be good to support that.

The largest impact would probably be during staging merges. @FRidh @vcunat would adding (part of) ROCm to nixpkgs be possible from a Hydra perspective?
