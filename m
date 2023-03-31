From: "dominikh" <dominikh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotraceui: init at 0.1.0
Date: Fri, 31 Mar 2023 08:03:25 +0000
Message-ID: <224032.c1491485548@nixpkgs.nixlore.dev>
In-Reply-To: <224032@nixpkgs.nixlore.dev>
References: <224032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224032#issuecomment-1491485548
X-GitHub-Login: dominikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could use some help with the Darwin failure (https://gist.github.com/GrahamcOfBorg/eaf6fd9838573e6958c192de995b210c). This derivation is an adaptation of [this flake](https://github.com/dominikh/gotraceui/blob/master/flake.nix), and the Darwin dependencies are copied from https://git.sr.ht/~eliasnaur/gio/tree/main/item/flake.nix – with the only change being that this derivation uses `darwin.apple_sdk` instead of `darwin.apple_sdk_11_0`

I don't have a Darwin system to test this on myself.
