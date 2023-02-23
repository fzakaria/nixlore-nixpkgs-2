From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: init 2.7.1; migrate to cudaPackages
Date: Thu, 23 Feb 2023 01:38:16 +0000
Message-ID: <217410.c1441116366@nixpkgs.nixlore.dev>
In-Reply-To: <217410@nixpkgs.nixlore.dev>
References: <217410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217410#issuecomment-1441116366
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and now introducing 2.7.1.

Builds just fine on CUDA.

2.7.1, like 2.7.0, fails on ROCm -- and in the same way, when linking. 2.6.2 remains the default for ROCm.
