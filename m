From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiny-cuda-nn,python3Packages.tiny-cuda-nn: init 1.6
Date: Fri, 17 Mar 2023 18:53:55 +0000
Message-ID: <218166.c1474273613@nixpkgs.nixlore.dev>
In-Reply-To: <218166@nixpkgs.nixlore.dev>
References: <218166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218166#issuecomment-1474273613
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 218166 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; cudaForwardCompat = false; cudaCapabilities = [ "8.6" ]; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- python310Packages.tiny-cuda-nn
- tiny-cuda-nn
