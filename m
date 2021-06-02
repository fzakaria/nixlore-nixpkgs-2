From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/test-driver: add shell_interact
Date: Wed, 02 Jun 2021 13:31:39 +0000
Message-ID: <125372.c853030472@nixpkgs.nixlore.dev>
In-Reply-To: <125372@nixpkgs.nixlore.dev>
References: <125372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125372#issuecomment-853030472
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The way I was thinking about implementing this was as Tmux session that would have a one "pane"(is that the right term?) for each VMs serial console.

> We could even have the default view be a split between machines spamming their dmesg/syslog and a clean Python shell (instead of the interleaved output we have now).

I'm currently working on some prototype with `tmux`. My main goal is split logs per systemd-unit for display only, but interleaving with the idea of this PR might be in order.

I opened a room for this PR, please join to have a little back and forth. I'd especially be interested to discuss with @Synthetica9 & @andir how we can coordinate / worl together on this.

https://matrix.to/#/#nixpkgs-pr-125372:matrix.org
