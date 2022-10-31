From: "CyborgPotato" <CyborgPotato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neuron: 7.5 -> 8.2.1
Date: Mon, 31 Oct 2022 14:24:44 +0000
Message-ID: <198093.c1297170022@nixpkgs.nixlore.dev>
In-Reply-To: <198093@nixpkgs.nixlore.dev>
References: <198093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198093#issuecomment-1297170022
X-GitHub-Login: CyborgPotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 198093` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 1 package failed to build:
> 3 packages built:

Just tested this build locally, it seems to be because mpi4py fails to build currently on Python9 for aarch64-darwin

Confirmed via hydra: https://hydra.nixos.org/job/nixpkgs/nixpkgs-unstable-aarch64-darwin/python39Packages.mpi4py.aarch64-darwin
