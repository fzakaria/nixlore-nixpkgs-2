From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Added packages n98-magerun and n98-magerun2
Date: Mon, 23 Jan 2023 13:30:24 +0000
Message-ID: <212249.c1400343327@nixpkgs.nixlore.dev>
In-Reply-To: <212249@nixpkgs.nixlore.dev>
References: <212249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212249#issuecomment-1400343327
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes yes we could and we already do, but if we could have things directly from Github and built from the source, it would be nice. Right now, nothing garanties me that the build on the website comes from the sources on Github.

My goal here is not to block contributions, on the contrary, I'm glad when I see them. However, since I know nothing about Magento, I think it's legitimate to see if there are better alternatives.

I (and other maintainers) are here to help and to make Nix greater than it is already, and I think it's our duty to make sure that new packages are carefully checked.

Anyway, after giving a second thought to it, copying the `phar` is our best option since we can't run `composer` during the `buildPhase`... since we don't have network access.

So, to summarize, things that are left to do:

1. Reopen this PR
2. Move the newly nix files in `misc/tools` 
3. One single commit per derivation (so 2 in total)

Once this is done, I guess other maintainers will comment as well, today is a busy day for me, I'll revisit this thread tomorrow.
