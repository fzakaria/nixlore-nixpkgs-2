From: "vobloeb" <vobloeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsLLVM: cross compiled package set using llvm compilers
Date: Sat, 16 Oct 2021 17:13:22 +0000
Message-ID: <121323.c944957872@nixpkgs.nixlore.dev>
In-Reply-To: <121323@nixpkgs.nixlore.dev>
References: <121323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121323#issuecomment-944957872
X-GitHub-Login: vobloeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's very nice, but it pins a particular LLVM version and libcxx, while it would be better to give user the choice.
Similar to `pkgsCross.<configuration>.hello`, it could be something like `pkgsCustomStdenv."llvmPackages_13.libcxxStdenv".hello`, `pkgsCustomStdenv."gcc11Stdenv".hello`, etc
