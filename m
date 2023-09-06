From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages.bintools-unwrapped: deduplicate
Date: Wed, 06 Sep 2023 16:56:32 +0000
Message-ID: <253546.c1708766826@nixpkgs.nixlore.dev>
In-Reply-To: <253546@nixpkgs.nixlore.dev>
References: <253546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253546#issuecomment-1708766826
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 253546` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  30 packages built:

- llvmPackages.bintools (llvmPackages_11.bintools)
- llvmPackages.bintools-unwrapped (llvmPackages_11.bintools-unwrapped)
- llvmPackages.bintoolsNoLibc (llvmPackages_11.bintoolsNoLibc)
- llvmPackages_10.bintools
- llvmPackages_10.bintools-unwrapped
- llvmPackages_10.bintoolsNoLibc
- llvmPackages_12.bintools
- llvmPackages_12.bintools-unwrapped
- llvmPackages_12.bintoolsNoLibc
- llvmPackages_13.bintools
- llvmPackages_13.bintools-unwrapped
- llvmPackages_13.bintoolsNoLibc
- llvmPackages_14.bintools
- llvmPackages_14.bintools-unwrapped
- llvmPackages_14.bintoolsNoLibc
- llvmPackages_15.bintools
- llvmPackages_15.bintools-unwrapped
- llvmPackages_15.bintoolsNoLibc
- llvmPackages_16.bintools
- llvmPackages_16.bintools-unwrapped
- llvmPackages_16.bintoolsNoLibc
- llvmPackages_7.bintools
- llvmPackages_7.bintools-unwrapped
- llvmPackages_7.bintoolsNoLibc
- llvmPackages_8.bintools
- llvmPackages_8.bintools-unwrapped
- llvmPackages_8.bintoolsNoLibc
- llvmPackages_9.bintools
- llvmPackages_9.bintools-unwrapped
- llvmPackages_9.bintoolsNoLibc

`nixpkgs-review pr 253546 --package-regex llvmPackages -c commit`
