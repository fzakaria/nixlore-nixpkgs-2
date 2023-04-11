From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jax: fix libstdc++ mismatch when built with CUDA
Date: Tue, 11 Apr 2023 18:51:28 +0000
Message-ID: <225661.c1503922762@nixpkgs.nixlore.dev>
In-Reply-To: <225661@nixpkgs.nixlore.dev>
References: <225661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225661#issuecomment-1503922762
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
❯ nix-build with-my-cuda.nix -A python3Packages.jax
/nix/store/i3sg8xpx1fzva7yjp2wdxcprd63c9kg8-python3.10-jax-0.4.1
```

`nixpkgs-review` with `cudaSupport` on the way (the cvxpy tests throttling again, idk why they get stuck)
