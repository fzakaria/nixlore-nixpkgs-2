From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Wed, 20 Oct 2021 11:25:49 +0000
Message-ID: <119110.c947573292@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-947573292
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is how it works.
Instead of passing a yarn.nix [here](https://github.com/NixOS/nixpkgs/pull/119110/files#diff-0a1e7951d6a22de2390949f9c8e9d2fc93de9e69c339245056bc46363f7375d2R9)
you need to pass `offlineCache` like [here](https://github.com/NixOS/nixpkgs/pull/140701/files#diff-3e604d30bf4e0ed1d3878ed4ea0efed9042113f6c9c3f3dcb3e09e6506ce4536R35). The function is called fetchYarnDeps and will use a sha256 (just like in the example).
Let me know if anything doesn't make sense. I'm also a little constrained for time, but things should improve next week. If you still need help then, just ping me.
