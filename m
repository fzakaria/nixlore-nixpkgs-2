From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [exploratory] Module system `types.record`, `types.fix`
Date: Thu, 30 May 2024 17:04:22 +0000
Message-ID: <257511.rc1621107616@nixpkgs.nixlore.dev>
In-Reply-To: <257511.patch.c76510919e37@nixpkgs.nixlore.dev>
References: <257511@nixpkgs.nixlore.dev> <257511.patch.c76510919e37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257511#discussion_r1621107616
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types/fix.nix b/lib/types/fix.nix

I feel like `fix` is rather useless in a world where we still have (more capable) `submodule`s to handle this aspect.
We could first, or only, make `record` useful on its own, for data modeling use cases, whereas `submodule` (or usually just `evalModules`) can continue to fill a more programming-like role.
