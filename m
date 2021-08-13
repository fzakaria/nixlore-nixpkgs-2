From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 21.1.6 -> 21.1.7
Date: Fri, 13 Aug 2021 14:01:37 +0000
Message-ID: <133617.r729650055@nixpkgs.nixlore.dev>
In-Reply-To: <133617@nixpkgs.nixlore.dev>
References: <133617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133617#pullrequestreview-729650055
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> Are the staging next mergers okay with it?

No complaints so far. The Mesa updates are non-breaking, especially the patch releases and regarding other packages (i.e. not breaking other builds). In theory Mesa updates should even be fine for `master` but the amount of rebuilds is still a bit high, unfortunately. `staging` is a bit too slow for Mesa updates.

If there should ever go something wrong the staging-next mergers can ping me and I'll have a look and we can even revert the update for the meantime. And AFAIK @vcunat already does **a lot** of the `staging`/`staging-next` work anyway.

Sometimes there are GPU-specific regressions but `staging` wouldn't help with that either.

Edit: I ran the Sway test manually without the GnuPG part as the tracker3 build seems to be broken atm: https://hydra.nixos.org/build/149835405 and https://github.com/NixOS/nixpkgs/pull/131928#issuecomment-897127341.

Reviewed-by: primeos <primeos@users.noreply.github.com>
