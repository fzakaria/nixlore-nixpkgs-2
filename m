From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] netbox: 3.3.9 -> 3.4.7, netbox_3_3: init at 3.3.10, RFC42-style options, more tests
Date: Sun, 12 Mar 2023 16:32:11 +0000
Message-ID: <206983.r1336052149@nixpkgs.nixlore.dev>
In-Reply-To: <206983@nixpkgs.nixlore.dev>
References: <206983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206983#pullrequestreview-1336052149
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The only problem I "still have" regarding this PR is the automatic migrations.
But it is hard to take a decision.
Well, we have explicit release notes about it, so this is only a weak blocker for me.
We should definitely ask what is upstream opinion on this now and if we need to introduce proper stateVersion and graceful upgrades.

Reviewed-by: RaitoBezarius <RaitoBezarius@users.noreply.github.com>
