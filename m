From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/containers: allow containers with long names to create private networks
Date: Thu, 25 Feb 2021 17:50:14 +0000
Message-ID: <100433.c786085855@nixpkgs.nixlore.dev>
In-Reply-To: <100433@nixpkgs.nixlore.dev>
References: <100433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100433#issuecomment-786085855
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new test already contains:
```nix
{
    boot.kernelPackages = pkgs.linuxPackages_latest;    
}
```
... plus it _passes_ on my machine, so I wouldn't bet my money on an older kernel being loaded.

I've just rebased my branch and we'll see now - maybe it was just some spurious failure.
