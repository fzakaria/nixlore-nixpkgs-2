From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: extend cc-wrapper and rewrite cudaStdenv to properly solve libstdc++ issues
Date: Mon, 17 Jun 2024 13:23:07 +0000
Message-ID: <226165.c2173387632@nixpkgs.nixlore.dev>
In-Reply-To: <226165@nixpkgs.nixlore.dev>
References: <226165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226165#issuecomment-2173387632
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge Is it currently possible to build CUDA-using apps and libraries with `clang`?

For example, OpenCV now has this:

https://github.com/NixOS/nixpkgs/blob/752c634c09ceb50c45e751f8791cb45cb3d46c9e/pkgs/development/libraries/opencv/4.x.nix#L96-L99

If I want to build OpenCV with `clang` to be able to use e.g. some of its sanitizers like `ASan` for debugging crashes, can I do that while still keeping CUDA support?

Is `cudaPackages.backendStdenv` GCC-only or can I override that somehow to get a `cudaPackages` where `backendStdenv` uses clang?

Thank you!
