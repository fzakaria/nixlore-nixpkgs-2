From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.mautrix: 0.5.8 -> 0.7.10
Date: Wed, 30 Sep 2020 14:06:19 +0000
Message-ID: <99144.c701413847@nixpkgs.nixlore.dev>
In-Reply-To: <99144@nixpkgs.nixlore.dev>
References: <99144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99144#issuecomment-701413847
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current `mautrix-telegram` release requires `<0.6` (https://github.com/tulir/mautrix-telegram/blob/v0.8.2/requirements.txt#L7), so this patch would break it.

@ryantm would you mind excluding this package from r-ryantm? It'd be better to only bump this on a new `mautrix-telegram` release.
