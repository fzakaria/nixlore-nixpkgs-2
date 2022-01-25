From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] noto-fonts-cjk: use sparse checkouts for smaller downloads
Date: Tue, 25 Jan 2022 17:45:04 +0000
Message-ID: <156342.c1021448519@nixpkgs.nixlore.dev>
In-Reply-To: <156342@nixpkgs.nixlore.dev>
References: <156342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156342#issuecomment-1021448519
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps there should be an update script.

I don't think it's [worth the effort](https://xkcd.com/1319/) to automate running nix-prefetch-url a dozen times. Noto updates are rare, 6 months to a year and a half between updates. Plus since they are talking about splitting the repo into two, an update script is likely to break.

But maybe there is some update script toolkit that makes writing them simple? That would be nice. Looking at [this chart](https://xkcd.com/1205/) it would be worth it if the update script could be written in 25 minutes.
