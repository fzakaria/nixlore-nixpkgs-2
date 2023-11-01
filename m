From: "twesterhout" <twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] arrayfire: 3.7.3 -> 3.9.0
Date: Wed, 01 Nov 2023 22:21:22 +0000
Message-ID: <250753.c1789769890@nixpkgs.nixlore.dev>
In-Reply-To: <250753@nixpkgs.nixlore.dev>
References: <250753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250753#issuecomment-1789769890
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @SomeoneSerge and @chessai, it's been a while (sorry), and I think it's time we finish and merge this. I've rebased the PR on the latest nixpkgs-unstable and ran all the tests (all three backends) on a local cluster node with NVidia V100 GPU (The system doesn't have NixOS, so using the GPU via Nix requires some hacks, and this is the reason the `nvidiaComputeDrivers` parameter exists -- see https://github.com/twesterhout/arrayfire-nix/blob/main/flake.nix#L21 and https://github.com/twesterhout/arrayfire-nix/blob/main/flake.nix#L83 for how it's used; sure, it's not ideal, but better than nothing I think...). I suggest we merge this and leave further improvements to other PRs.
