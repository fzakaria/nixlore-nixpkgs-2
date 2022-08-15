From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: resolve failed wrapping if a plugin has no data path
Date: Mon, 15 Aug 2022 13:39:41 +0000
Message-ID: <186787.r1072700416@nixpkgs.nixlore.dev>
In-Reply-To: <186787@nixpkgs.nixlore.dev>
References: <186787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186787#pullrequestreview-1072700416
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

:thinking: I don't see a good way to predict which ones don't have a said directory.

The said change was added to maybe avoid a conflict, but considering how on other distros people throw those files in the FHS, we can blindly trust it won't happen here too.

TL;DR: I'm okay with this reversion.

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
