From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [21.11] tzdata: 2021c -> 2022a
Date: Wed, 23 Mar 2022 15:47:56 +0000
Message-ID: <165454.c1076503218@nixpkgs.nixlore.dev>
In-Reply-To: <165454@nixpkgs.nixlore.dev>
References: <165454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165454#issuecomment-1076503218
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While you backported the version bumps, you miss commit ccdaaa0788e0ca0134ad1a43ee8e91dd5068a624 from PR #151247. I'm not saying that it should be included, just saying that it would be there if everything from staging(-next) would be backported to staging-21.11. (E.g. via `git rebase -i origin/staging-21.11`, then filter in vim with `:%!grep tzdata` and manually remove the unrelated commit (python pkg tzdata))
