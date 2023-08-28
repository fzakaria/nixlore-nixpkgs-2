From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: 2.7.1 -> 2.7.2
Date: Mon, 28 Aug 2023 04:22:42 +0000
Message-ID: <251872.c1694983373@nixpkgs.nixlore.dev>
In-Reply-To: <251872@nixpkgs.nixlore.dev>
References: <251872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251872#issuecomment-1694983373
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/rocm-maintainers I was unable to build 2.7.2 for ROCm with just the `rocmSupport = true` flag in `nixpkgs.config`. (So no change from 2.7.1, which also did not build.)

Is it possible the generated binary is large enough that it's failing to link? Is there a flag I can set in `nixpkgs.config` to reduce the number of GPU targets to build for? For example, with CUDA we use `nixpkgs.config.cudaCapabilities` as a list of targets to build for.
