From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boost: use b2 from boost-build for building
Date: Wed, 04 Aug 2021 10:00:40 +0000
Message-ID: <132597.c892529204@nixpkgs.nixlore.dev>
In-Reply-To: <132597@nixpkgs.nixlore.dev>
References: <132597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132597#issuecomment-892529204
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The two boost versions that are failing on darwin are already failing on master: [boost166](https://hydra.nixos.org/job/nixpkgs/trunk/boost166.x86_64-darwin) and [boost168](https://hydra.nixos.org/job/nixpkgs/trunk/boost168.x86_64-darwin).

In that sense, I think this is good to go in principle: All versions build for aarch64-linux, x86_64-linux and no new regressions for darwin. Will rebase on staging now.
