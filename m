From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaxlib: cudatoolkit is necessary in propagatedBuildInputs when cudaSupport is enabled
Date: Thu, 17 Mar 2022 21:11:38 +0000
Message-ID: <164176.c1071503717@nixpkgs.nixlore.dev>
In-Reply-To: <164176@nixpkgs.nixlore.dev>
References: <164176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164176#issuecomment-1071503717
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, ptxas is now symbolically linked into jaxlib's `$out/bin` in https://github.com/NixOS/nixpkgs/pull/164176/commits/f9588d69667011ce5e23ab5ca3c5f2c3ab636113 per @FRidh's feedback. Let me know what you guys think!

The tests in https://github.com/samuela/cuda-nix-testsuite/ are all passing.
