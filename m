From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: fix cross compilation
Date: Wed, 21 Sep 2022 11:58:09 +0000
Message-ID: <192167.c1253604118@nixpkgs.nixlore.dev>
In-Reply-To: <192167@nixpkgs.nixlore.dev>
References: <192167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192167#issuecomment-1253604118
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First, thanks for contribution.

I tried to replicate problem with:
`nix build .#pkgsCross.aarch64-multiplatform.k3s`
But it compiled fine.

How were you able to find this out? (I want to learn.)
