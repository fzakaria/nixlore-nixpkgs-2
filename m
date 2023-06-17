From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: Separate cache and unwrapped derivations
Date: Sat, 17 Jun 2023 10:59:26 +0000
Message-ID: <238177.c1595708687@nixpkgs.nixlore.dev>
In-Reply-To: <238177@nixpkgs.nixlore.dev>
References: <238177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238177#issuecomment-1595708687
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've considered this but I don't like this. We'd have to copy 630 mb(flutter's files, not including bin/cache/dart-sdk and bin/cache/artifacts/engine) for every combination and then rely on nix store optimizations to hard link to save space.

> I'd say with the patch separating the cache is a cleaner method and considering the modified lines haven't been changed in 2 years, i doubt it will break often..

> But if you're really against adding a patch I can drop this and make it copy instead.

You raise a good point with the combinations. LGTM.
