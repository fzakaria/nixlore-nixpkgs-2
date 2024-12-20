From: "Snektron" <Snektron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Fri, 20 Dec 2024 23:14:29 +0000
Message-ID: <197885.c2557868930@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-2557868930
X-GitHub-Login: Snektron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overall I'm searching for solution for this question too. LLVM 19 added new targets like [gfx9-generic](https://llvm.org/docs/AMDGPUUsage.html#generic-processor-versioning:~:text=Target%20Restrictions-,gfx9%2Dgeneric,-amdgcn) so there are 6 targets at most, but even then it is still too much.

Be advised that these targets are often not tested or optimized for. For example, rocPRIM does not have tunings for these architectures.
