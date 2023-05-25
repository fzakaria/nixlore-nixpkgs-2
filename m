From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch: update CUDA capabilities for v2.0.1 release
Date: Thu, 25 May 2023 23:01:52 +0000
Message-ID: <234085.c1563611443@nixpkgs.nixlore.dev>
In-Reply-To: <234085@nixpkgs.nixlore.dev>
References: <234085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234085#issuecomment-1563611443
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 234085 --extra-nixpkgs-config '{ config = { allowUnfree = true; cudaSupport = true; cudaCapabilities = [ "8.9" ]; }; }'` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

---

There's no output: with the default CUDA version of 11.7, these new capabilities aren't available and so there are no changes which require rebuilds.
