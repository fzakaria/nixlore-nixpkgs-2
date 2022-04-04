From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 01:17:39 +0000
Message-ID: <167016.c1087010922@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#issuecomment-1087010922
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Ok, so I'm taking a stab at migrating [cuda-samples](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test/cuda/cuda-samples/generic.nix) to use this PR, and I'm not able to locate cuBLAS in the new package set. How do I access that? We should prob add that as well?~

I'm a dumdum it's `libcublas`.
