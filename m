From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pipewire 0.3.67 + big module cleanup
Date: Fri, 10 Mar 2023 09:09:54 +0000
Message-ID: <220332.r1334405042@nixpkgs.nixlore.dev>
In-Reply-To: <220332@nixpkgs.nixlore.dev>
References: <220332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220332#pullrequestreview-1334405042
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good, should make future updates a lot simpler since we won't have to care about default config changes any more. I'd have to check what this implies for my filter-chain and custom node setups. I guess I'd just keep my existing setup for those since it was just writing custom files to /etc to begin with.

But it'll be at least one more week before I can get to that so it's probably not necessary to wait for me if there seems to be a consensus already.
