From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use unix socket for redis
Date: Thu, 16 Nov 2023 09:26:52 +0000
Message-ID: <117501.c1814075748@nixpkgs.nixlore.dev>
In-Reply-To: <117501@nixpkgs.nixlore.dev>
References: <117501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117501#issuecomment-1814075748
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been open for a long time, but unfortunately I still don't understand why we need this. Even the [official Mastodon scaling guide](https://docs.joinmastodon.org/admin/scaling/) doesn't mention running Redis on another machine, only splitting up the cache.

Do you really run into performance problems with an on-server Redis database, @Izorkin ? Because I'd be against another feature of the Mastodon module if it would be just for the sake of allowing for even more flexibility. The Mastodon module is already suffering from feature creep imo.
