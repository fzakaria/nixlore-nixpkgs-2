From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add randomizedDelaySec, persistent options to nix-gc and auto-upgrade
Date: Tue, 29 Dec 2020 21:05:48 +0000
Message-ID: <107805.r559699686@nixpkgs.nixlore.dev>
In-Reply-To: <107805@nixpkgs.nixlore.dev>
References: <107805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107805#pullrequestreview-559699686
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I like the idea. I made nix-gc persistent on the side for the same reason, but it's nicer to have a proper fix. I will test both modules on my infrastructure this week.

Your commit doesn't follow CONTRIBUTING.md. Ideally, you should split it into two, namely
- nixos/nix-gc: add persistent and randomizeDelaySec options
- nixos/auto-upgrade: add persistent option
