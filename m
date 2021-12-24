From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.jaxlib: refactor to support Nix-based builds
Date: Fri, 24 Dec 2021 06:26:34 +0000
Message-ID: <151909.r839753628@nixpkgs.nixlore.dev>
In-Reply-To: <151909@nixpkgs.nixlore.dev>
References: <151909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151909#pullrequestreview-839753628
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Excellent work getting this to build! I'm excited to get it merged.

I'm getting a build failure on `jax` though: https://gist.github.com/samuela/698702af07f317e9b66135626f3de49c. Something about `libjpeg.so.62`...
