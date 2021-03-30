From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] kakoune: find plugins with GitHub's search API
Date: Tue, 30 Mar 2021 22:08:29 +0000
Message-ID: <118109.c810610837@nixpkgs.nixlore.dev>
In-Reply-To: <118109@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109#issuecomment-810610837
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Can the blocklist use `owner/repo`? There are some repos using the same name, e.g. `kakoune-rainbow` exists 3x on GitHub, which is already a problem for package names.

I actually was using `owner/repo` for the blocklist originally, but since the script currently errors on name collisions, I figured it was better to avoid them. Wouldn't be too hard to add them back though, as I see your point.

> 2. `parinfer-rust` is already a standalone package like `kak-lsp`, so it should be on the blocklist.

Good catch, I'll add it to the list and rebase.

> I’ll take a deeper look in the next days.

Sounds great! Thanks.
