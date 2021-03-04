From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Thu, 04 Mar 2021 09:46:12 +0000
Message-ID: <113940.c790481839@nixpkgs.nixlore.dev>
In-Reply-To: <113940@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#issuecomment-790481839
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse its popularity/adaptation is yet to be decided, it's happening just now. the promise is big, and the topic is important (an uncesorable, encrypted p2p storage and messaging network, using Ethereum-based incentives).

for now i'm the only maintainer of the nix package, but as it wasn't really functional yet (no support for multiple instances), and it is not yet advertised in the docs, it got little attention. currently people are running multiple Bee instances using docker-compose, but publishing it in the docs would probably bring in some nixos users.

if you're concerned about the maintenance, then you can just remove it any time if, for whatever reason, it starts to bitrot.

but i'm also open for any suggestions on how to make it simpler.
