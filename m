From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: Allow impure cache.
Date: Sat, 26 Sep 2020 01:03:53 +0000
Message-ID: <98813.c699255056@nixpkgs.nixlore.dev>
In-Reply-To: <98813@nixpkgs.nixlore.dev>
References: <98813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98813#issuecomment-699255056
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't know about https://github.com/edolstra/import-cargo and all the rest require generating files instead just just using the regular cargo setup for development.  I guess I'll have to check out the status of flakes to see if that one will work well.

However IIUC even in that case it won't cache the incremental build of the crate itself. However as long as I don't need to rebuild dependencies it will be fast enough for my CI.
