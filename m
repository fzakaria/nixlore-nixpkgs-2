From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: Add QEMU wrapper to preserve argv[0]
Date: Thu, 28 Oct 2021 09:12:38 +0000
Message-ID: <143060.c953660496@nixpkgs.nixlore.dev>
In-Reply-To: <143060@nixpkgs.nixlore.dev>
References: <143060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143060#issuecomment-953660496
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I implemented the suggestion from @oxalica in https://github.com/NixOS/nixpkgs/pull/115406#issuecomment-952610803 and coreutils can now be built under binfmt. I did a `--check` build and the results match what I got from native riscv64. The old version is [here](https://github.com/zhaofengli/nixpkgs/tree/binfmt-argv0-old) for comparison.
