From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] matrix-synapse: 1.47.0 -> 1.47.1
Date: Tue, 23 Nov 2021 13:05:04 +0000
Message-ID: <147124.r813631227@nixpkgs.nixlore.dev>
In-Reply-To: <147124@nixpkgs.nixlore.dev>
References: <147124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147124#pullrequestreview-813631227
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

These tests still succeed (same as on non-backport):

```
nixos/tests/matrix/mjolnir.nix
nixos/tests/matrix-synapse.nix
nixos/tests/matrix/pantalaimon.nix
nixos/tests/matrix-appservice-irc.nix
```

Reviewed-by: Synthetica9 <Synthetica9@users.noreply.github.com>
