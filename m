From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfabric: revert to 1.15.1
Date: Sat, 28 Jan 2023 03:07:37 +0000
Message-ID: <212961.r1273753752@nixpkgs.nixlore.dev>
In-Reply-To: <212961@nixpkgs.nixlore.dev>
References: <212961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212961#pullrequestreview-1273753752
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The mpi4py failure seems specific to x86_64-linux on Hydra, so I'm not in favour of reverting it. Meanwhile, is it a coincidence that the `enablePsm2` and `enableOpx` flags are also specific to x86_64-linux?
