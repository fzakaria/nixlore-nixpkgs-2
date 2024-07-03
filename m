From: "seanrmurphy" <seanrmurphy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: miniflare
Date: Wed, 03 Jul 2024 09:53:25 +0000
Message-ID: <176235.c2205608866@nixpkgs.nixlore.dev>
In-Reply-To: <176235@nixpkgs.nixlore.dev>
References: <176235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176235#issuecomment-2205608866
X-GitHub-Login: seanrmurphy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems `miniflare` itself is now bundled inside `workers-sdk` - not sure if it makes sense to have a separate `miniflare` and I also note that the repo linked above is only receiving security patches.

Myself and @dezren39 have been looking at packaging `wrangler` on #322573 - currently looking into the `workerd` packaging (which is how I ended up here...)
