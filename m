From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin 10.5.5 -> 10.6.0
Date: Mon, 03 Aug 2020 08:25:51 +0000
Message-ID: <93654.r459810182@nixpkgs.nixlore.dev>
In-Reply-To: <93654@nixpkgs.nixlore.dev>
References: <93654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93654#pullrequestreview-459810182
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Few remarks.

As mentioned by @minijackson this approach is not completely usual in the nixos ecosystem. Having this behavior governed by an option (`jellyfin.versioned_statedir` or something else, I am terrible with finding good concise names) could be beneficial. In many systems, it would make sense to just use the service as it is currently, and rely on a generic backup system aside (I guess).

I do not really have a strong opinion on where this should go, so I’ll let @minijackson decide as module maintainer ^_^

Anyway @Church- thanks a lot for your contribution and work, sorry this takes so long.
